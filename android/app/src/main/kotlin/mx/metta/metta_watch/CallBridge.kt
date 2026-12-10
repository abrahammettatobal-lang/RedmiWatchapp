// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.os.Build
import android.telecom.TelecomManager
import android.telephony.PhoneStateListener
import android.telephony.TelephonyManager
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/** Incoming calls (metta_watch/calls) and answer/reject/mute (metta_watch/calls_ctl). */
object CallBridge {
    private val events = Sink()
    private lateinit var app: Context
    private var registered = false
    private var lastNumber = ""

    private val permissions: Array<String>
        get() = buildList {
            add(Manifest.permission.READ_PHONE_STATE)
            add(Manifest.permission.READ_CALL_LOG) // the number of the caller
            add(Manifest.permission.ANSWER_PHONE_CALLS)
        }.toTypedArray()

    fun register(context: Context, m: BinaryMessenger) {
        app = context
        events.onListen = { startListening() }
        EventChannel(m, "metta_watch/calls").setStreamHandler(events)
        MethodChannel(m, "metta_watch/calls_ctl").setMethodCallHandler { call, result ->
            when (call.method) {
                "requestAccess" -> Permissions.request(app, permissions) { ok ->
                    if (ok) startListening()
                    result.success(ok)
                }
                "accept" -> {
                    telecom()?.let { if (has(Manifest.permission.ANSWER_PHONE_CALLS)) acceptCall(it) }
                    result.success(null)
                }
                "reject" -> {
                    telecom()?.let { if (has(Manifest.permission.ANSWER_PHONE_CALLS) && Build.VERSION.SDK_INT >= 28) endCall(it) }
                    result.success(null)
                }
                "mute" -> {
                    telecom()?.let { if (has(Manifest.permission.READ_PHONE_STATE)) silence(it) }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun has(p: String) = Permissions.has(app, p)
    private fun telecom() = app.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager

    @SuppressLint("MissingPermission")
    private fun acceptCall(t: TelecomManager) = t.acceptRingingCall()

    @SuppressLint("MissingPermission", "NewApi")
    private fun endCall(t: TelecomManager) {
        @Suppress("DEPRECATION")
        t.endCall()
    }

    @SuppressLint("MissingPermission")
    private fun silence(t: TelecomManager) = t.silenceRinger()

    private fun onState(state: Int, number: String?) {
        if (!number.isNullOrEmpty()) lastNumber = number
        val name = when (state) {
            TelephonyManager.CALL_STATE_RINGING -> "ringing"
            TelephonyManager.CALL_STATE_OFFHOOK -> "active"
            else -> "ended"
        }
        events.send(mapOf("state" to name, "number" to lastNumber))
        if (state == TelephonyManager.CALL_STATE_IDLE) lastNumber = ""
    }

    @SuppressLint("MissingPermission")
    private fun startListening() {
        if (registered || !has(Manifest.permission.READ_PHONE_STATE)) return
        val tm = app.getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
        registered = true
        // The deprecated listener still works on current Android and is the
        // only callback that passes the caller's number (with READ_CALL_LOG).
        @Suppress("DEPRECATION")
        tm.listen(object : PhoneStateListener() {
            @Deprecated("Deprecated in Java")
            override fun onCallStateChanged(state: Int, phoneNumber: String?) = onState(state, phoneNumber)
        }, PhoneStateListener.LISTEN_CALL_STATE)
    }
}

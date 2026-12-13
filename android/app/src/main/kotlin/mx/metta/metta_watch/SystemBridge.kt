// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.content.Context
import android.content.Intent
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.os.Build
import java.io.File
import androidx.core.content.ContextCompat
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** metta_watch/system: find my phone, background service. PC-only methods answer with defaults. */
object SystemBridge {
    private lateinit var app: Context
    private var ringtone: Ringtone? = null

    fun register(context: Context, m: BinaryMessenger) {
        app = context
        MethodChannel(m, "metta_watch/system").setMethodCallHandler { call, result ->
            when (call.method) {
                "startRinging" -> {
                    startRinging()
                    result.success(null)
                }
                "stopRinging" -> {
                    ringtone?.stop()
                    ringtone = null
                    result.success(null)
                }
                "background" -> {
                    val on = call.arguments as Boolean
                    val i = Intent(app, WatchService::class.java)
                    if (on) ContextCompat.startForegroundService(app, i) else app.stopService(i)
                    // Remembered so the service comes back after an update.
                    app.getSharedPreferences("app_updater", Context.MODE_PRIVATE).edit().putBoolean("background", on).apply()
                    result.success(null)
                }
                // The watch needs the zone's id (America/Mexico_City), not "CST".
                "timeZoneId" -> result.success(java.util.TimeZone.getDefault().id)
                // Taken from Android, not Dart, so the watch gets the phone's own offset.
                "utcOffsetMinutes" -> result.success(
                    java.util.TimeZone.getDefault().getOffset(System.currentTimeMillis()) / 60000
                )
                "idleSeconds" -> result.success(0)
                "focusMode" -> result.success(false)
                "lock", "sendKey", "autostart" -> result.success(null)
                "installApk" -> {
                    val file = File(call.arguments as String)
                    val updates = File(app.cacheDir, "updates").canonicalPath
                    if (!file.canonicalPath.startsWith(updates) || !file.exists()) {
                        result.error("apk", "No encontré el archivo descargado.", null)
                    } else {
                        try {
                            AppUpdater.install(app, file)
                            result.success(null)
                        } catch (e: Exception) {
                            result.error("apk", "Android no aceptó la actualización: ${e.message}", null)
                        }
                    }
                }
                "lastUpdateError" -> result.success(AppUpdater.lastError(app))
                else -> result.notImplemented()
            }
        }
    }

    private fun startRinging() {
        ringtone?.stop()
        val uri = RingtoneManager.getActualDefaultRingtoneUri(app, RingtoneManager.TYPE_ALARM)
            ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
        val r = RingtoneManager.getRingtone(app, uri) ?: return
        r.audioAttributes = AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM).build()
        if (Build.VERSION.SDK_INT >= 28) r.isLooping = true
        r.play()
        ringtone = r
    }
}

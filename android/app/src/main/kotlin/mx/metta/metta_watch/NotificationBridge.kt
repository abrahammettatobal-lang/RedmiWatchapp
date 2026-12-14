// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.app.Notification
import android.app.RemoteInput
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/**
 * Status bar notifications to Dart (channel metta_watch/notifications) and
 * reply/dismiss back (metta_watch/notifications_ctl).
 */
object NotificationBridge {
    val events = Sink()
    private lateinit var app: Context

    fun register(context: Context, m: BinaryMessenger) {
        app = context
        rebind(context)
        EventChannel(m, "metta_watch/notifications").setStreamHandler(events)
        MethodChannel(m, "metta_watch/notifications_ctl").setMethodCallHandler { call, result ->
            when (call.method) {
                "hasAccess" -> result.success(hasAccess(app))
                "listenerConnected" -> result.success(WatchNotificationListener.instance != null)
                "rebind" -> {
                    rebind(app)
                    result.success(null)
                }
                "requestAccess" -> {
                    if (!hasAccess(app)) {
                        val i = Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        app.startActivity(i)
                    }
                    result.success(hasAccess(app))
                }
                "reply" -> result.success(
                    WatchNotificationListener.instance?.reply(call.argument<String>("key")!!, call.argument<String>("text")!!) ?: false
                )
                "action" -> result.success(
                    WatchNotificationListener.instance?.runAction(call.argument<String>("key")!!, call.argument<Int>("index")!!) ?: false
                )
                "dismiss" -> {
                    WatchNotificationListener.instance?.cancelNotification(call.argument<String>("key")!!)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    /**
     * Asks Android to connect the listener again. After an update Android
     * sometimes leaves it disconnected, and no notification arrives even
     * though the permission is still on.
     */
    fun rebind(context: Context) {
        if (Build.VERSION.SDK_INT < 24) return
        if (!hasAccess(context) || WatchNotificationListener.instance != null) return
        try {
            NotificationListenerService.requestRebind(ComponentName(context, WatchNotificationListener::class.java))
        } catch (e: Exception) {
            android.util.Log.w("NotificationBridge", "No pude reconectar el lector: ${e.message}")
        }
    }

    fun hasAccess(context: Context): Boolean {
        val flat = Settings.Secure.getString(context.contentResolver, "enabled_notification_listeners") ?: return false
        val me = ComponentName(context, WatchNotificationListener::class.java).flattenToString()
        return flat.split(':').any { it == me }
    }
}

class WatchNotificationListener : NotificationListenerService() {
    private val replies = mutableMapOf<String, Notification.Action>()

    /** The notification's own buttons (Mark as read, Archive…), without the reply one. */
    private val buttons = mutableMapOf<String, List<Notification.Action>>()

    override fun onListenerConnected() {
        instance = this
        MediaBridge.listenerReady(this)
    }

    override fun onListenerDisconnected() {
        if (instance === this) instance = null
        NotificationBridge.rebind(applicationContext)
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        if (sbn.packageName == packageName) return
        val n = sbn.notification
        // Group summaries repeat their children.
        if (n.flags and Notification.FLAG_GROUP_SUMMARY != 0) return
        val extras: Bundle = n.extras
        val title = extras.getCharSequence(Notification.EXTRA_TITLE)?.toString() ?: ""
        val body = (extras.getCharSequence(Notification.EXTRA_BIG_TEXT) ?: extras.getCharSequence(Notification.EXTRA_TEXT))?.toString() ?: ""
        if (title.isEmpty() && body.isEmpty()) return

        val reply = n.actions?.firstOrNull { a -> a.remoteInputs?.any { it.allowFreeFormInput } == true }
        if (reply != null) replies[sbn.key] = reply else replies.remove(sbn.key)
        val others = n.actions?.filter { a ->
            a !== reply && a.actionIntent != null && a.remoteInputs.isNullOrEmpty() && !a.title.isNullOrBlank()
        }?.take(4) ?: emptyList()
        if (others.isNotEmpty()) buttons[sbn.key] = others else buttons.remove(sbn.key)
        if (buttons.size > 200) buttons.remove(buttons.keys.first())
        if (replies.size > 200) replies.remove(replies.keys.first())

        NotificationBridge.events.send(
            mapOf(
                "key" to sbn.key,
                "appId" to sbn.packageName,
                "appName" to appName(sbn.packageName),
                "title" to title,
                "body" to body,
                "when" to sbn.postTime,
                "ongoing" to sbn.isOngoing,
                "replies" to if (reply != null) listOf(reply.title?.toString() ?: "Responder") else emptyList<String>(),
                "actions" to others.map { it.title.toString() },
            )
        )
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification) {
        replies.remove(sbn.key)
        buttons.remove(sbn.key)
        NotificationBridge.events.send(mapOf("removed" to true, "key" to sbn.key))
    }

    fun reply(key: String, text: String): Boolean {
        val action = replies[key] ?: return false
        val inputs = action.remoteInputs ?: return false
        val intent = Intent()
        val results = Bundle()
        for (ri in inputs) results.putCharSequence(ri.resultKey, text)
        RemoteInput.addResultsToIntent(inputs, intent, results)
        return try {
            action.actionIntent.send(this, 0, intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    /** Presses one of the notification's own buttons, as if tapped on the phone. */
    fun runAction(key: String, index: Int): Boolean {
        val action = buttons[key]?.getOrNull(index) ?: return false
        return try {
            action.actionIntent.send()
            true
        } catch (e: Exception) {
            false
        }
    }

    private fun appName(pkg: String): String = try {
        val pm = packageManager
        val info = if (Build.VERSION.SDK_INT >= 33) {
            pm.getApplicationInfo(pkg, PackageManager.ApplicationInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            pm.getApplicationInfo(pkg, 0)
        }
        pm.getApplicationLabel(info).toString()
    } catch (e: Exception) {
        pkg
    }

    companion object {
        @Volatile var instance: WatchNotificationListener? = null
    }
}

// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.content.Context
import android.content.Intent
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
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
                // Self-update: allow installs from this app, then hand the APK to the installer.
                "canInstallApks" -> result.success(
                    Build.VERSION.SDK_INT < 26 || app.packageManager.canRequestPackageInstalls()
                )
                "openInstallSettings" -> {
                    val i = Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${app.packageName}"))
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    app.startActivity(i)
                    result.success(null)
                }
                "installApk" -> {
                    val file = File(call.arguments as String)
                    val updates = File(app.cacheDir, "updates").canonicalPath
                    if (!file.canonicalPath.startsWith(updates) || !file.exists()) {
                        result.error("apk", "No encontré el archivo descargado.", null)
                    } else {
                        val uri = FileProvider.getUriForFile(app, "${app.packageName}.updates", file)
                        val i = Intent(Intent.ACTION_VIEW)
                            .setDataAndType(uri, "application/vnd.android.package-archive")
                            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
                        app.startActivity(i)
                        result.success(null)
                    }
                }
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

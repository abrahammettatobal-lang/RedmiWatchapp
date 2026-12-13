// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.os.Build
import android.util.Log
import androidx.core.content.ContextCompat
import java.io.File

/**
 * Installs an update of this app with a PackageInstaller session. From Android
 * 12 on, once this app installed itself once, later updates need no tap.
 * The first time, Android asks to confirm (and, if needed, to allow installs
 * from this app); that screen comes from the session's status.
 */
object AppUpdater {
    private const val TAG = "AppUpdater"

    fun install(context: Context, apk: File) {
        val pi = context.packageManager.packageInstaller
        val params = PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL)
        params.setAppPackageName(context.packageName)
        if (Build.VERSION.SDK_INT >= 31) {
            params.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED)
        }
        val id = pi.createSession(params)
        pi.openSession(id).use { session ->
            session.openWrite("update.apk", 0, apk.length()).use { out ->
                apk.inputStream().use { it.copyTo(out) }
                session.fsync(out)
            }
            val flags = PendingIntent.FLAG_UPDATE_CURRENT or
                (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)
            val status = PendingIntent.getBroadcast(
                context, id, Intent(context, UpdateStatusReceiver::class.java), flags
            )
            session.commit(status.intentSender)
        }
    }

    fun lastError(context: Context): String? =
        context.getSharedPreferences("app_updater", Context.MODE_PRIVATE).getString("error", null)

    internal fun setError(context: Context, message: String?) {
        context.getSharedPreferences("app_updater", Context.MODE_PRIVATE).edit().putString("error", message).apply()
        if (message != null) Log.w(TAG, message)
    }
}

/** Gets the session's result; shows Android's confirm screen when it asks for one. */
class UpdateStatusReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE)) {
            PackageInstaller.STATUS_PENDING_USER_ACTION -> {
                @Suppress("DEPRECATION")
                val confirm = if (Build.VERSION.SDK_INT >= 33) {
                    intent.getParcelableExtra(Intent.EXTRA_INTENT, Intent::class.java)
                } else {
                    intent.getParcelableExtra(Intent.EXTRA_INTENT)
                }
                if (confirm != null) {
                    confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    try {
                        context.startActivity(confirm)
                    } catch (e: Exception) {
                        AppUpdater.setError(context, "Android no dejó mostrar la confirmación: ${e.message}")
                    }
                }
            }
            PackageInstaller.STATUS_SUCCESS -> AppUpdater.setError(context, null)
            else -> AppUpdater.setError(
                context,
                intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE) ?: "Android no instaló la actualización.",
            )
        }
    }
}

/** After an update, starts the watch service again so the watch reconnects without opening the app. */
class AppReplacedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Intent.ACTION_MY_PACKAGE_REPLACED) return
        NotificationBridge.rebind(context)
        val keep = context.getSharedPreferences("app_updater", Context.MODE_PRIVATE).getBoolean("background", false)
        if (!keep) return
        try {
            ContextCompat.startForegroundService(context, Intent(context, WatchService::class.java))
        } catch (e: Exception) {
            Log.w("AppUpdater", "No pude reabrir el servicio: ${e.message}")
        }
    }
}

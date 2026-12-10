// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.app.Activity
import android.content.Context
import android.content.pm.PackageManager
import android.os.Handler
import android.os.Looper
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

/** Registers every platform channel that lib/platform/channels.dart and spp_transport.dart use. */
object Bridges {
    var activity: Activity? = null
    val main = Handler(Looper.getMainLooper())

    fun register(context: Context, engine: FlutterEngine) {
        val m = engine.dartExecutor.binaryMessenger
        NotificationBridge.register(context, m)
        CallBridge.register(context, m)
        MediaBridge.register(context, m)
        SppBridge.register(context, m)
        SystemBridge.register(context, m)
    }
}

/** An EventChannel sink that can be fed from any thread. */
class Sink : EventChannel.StreamHandler {
    @Volatile private var sink: EventChannel.EventSink? = null
    var onListen: (() -> Unit)? = null
    var onCancel: (() -> Unit)? = null

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
        onListen?.invoke()
    }

    override fun onCancel(arguments: Any?) {
        sink = null
        onCancel?.invoke()
    }

    val listening get() = sink != null

    fun send(value: Any?) {
        Bridges.main.post { sink?.success(value) }
    }
}

/** Runtime permission requests, answered through a callback. */
object Permissions {
    private var next = 100
    private val waiting = mutableMapOf<Int, (Boolean) -> Unit>()

    fun has(context: Context, vararg names: String) =
        names.all { ContextCompat.checkSelfPermission(context, it) == PackageManager.PERMISSION_GRANTED }

    fun request(context: Context, names: Array<String>, done: (Boolean) -> Unit) {
        if (names.isEmpty() || has(context, *names)) return done(true)
        val a = Bridges.activity ?: return done(false)
        val code = next++
        waiting[code] = done
        ActivityCompat.requestPermissions(a, names, code)
    }

    fun onResult(code: Int, results: IntArray) {
        val cb = waiting.remove(code) ?: return
        cb(results.isNotEmpty() && results.all { it == PackageManager.PERMISSION_GRANTED })
    }
}

// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor

/**
 * Keeps one Flutter engine for the whole process, so the watch connection
 * survives when the user closes the screen (WatchService keeps the process up).
 */
class MainActivity : FlutterActivity() {
    override fun provideFlutterEngine(context: Context): FlutterEngine = engine(context.applicationContext)

    override fun shouldDestroyEngineWithHost(): Boolean = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        Bridges.activity = this
    }

    override fun onDestroy() {
        if (Bridges.activity === this) Bridges.activity = null
        super.onDestroy()
    }

    @Deprecated("Deprecated in Java")
    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        Permissions.onResult(requestCode, grantResults)
    }

    companion object {
        private var cached: FlutterEngine? = null

        fun engine(context: Context): FlutterEngine {
            cached?.let { return it }
            val e = FlutterEngine(context)
            e.dartExecutor.executeDartEntrypoint(DartExecutor.DartEntrypoint.createDefault())
            Bridges.register(context, e)
            cached = e
            return e
        }
    }
}

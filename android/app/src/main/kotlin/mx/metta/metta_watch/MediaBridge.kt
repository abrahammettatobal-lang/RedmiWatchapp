// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.content.ComponentName
import android.content.Context
import android.media.AudioManager
import android.media.MediaMetadata
import android.media.session.MediaController
import android.media.session.MediaSessionManager
import android.media.session.PlaybackState
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/**
 * Now playing and transport controls through MediaSessionManager. Android only
 * lets a notification listener read other apps' sessions, so this starts once
 * WatchNotificationListener is connected.
 */
object MediaBridge {
    private val events = Sink()
    private lateinit var app: Context
    private var manager: MediaSessionManager? = null
    private var controller: MediaController? = null

    private val callback = object : MediaController.Callback() {
        override fun onMetadataChanged(metadata: MediaMetadata?) = publish()
        override fun onPlaybackStateChanged(state: PlaybackState?) = publish()
        override fun onSessionDestroyed() {
            controller = null
            pickController()
        }
    }

    private val sessionsListener = MediaSessionManager.OnActiveSessionsChangedListener { pickController() }

    fun register(context: Context, m: BinaryMessenger) {
        app = context
        events.onListen = { publish() }
        EventChannel(m, "metta_watch/media").setStreamHandler(events)
        MethodChannel(m, "metta_watch/media_ctl").setMethodCallHandler { call, result ->
            if (call.method != "command") return@setMethodCallHandler result.notImplemented()
            command(call.arguments as String)
            result.success(null)
        }
    }

    fun listenerReady(context: Context) {
        val mgr = context.getSystemService(Context.MEDIA_SESSION_SERVICE) as MediaSessionManager
        val component = ComponentName(context, WatchNotificationListener::class.java)
        try {
            mgr.addOnActiveSessionsChangedListener(sessionsListener, component)
            manager = mgr
            pickController()
        } catch (e: SecurityException) {
            // Notification access was revoked.
        }
    }

    private fun pickController() {
        val mgr = manager ?: return
        val list = try {
            mgr.getActiveSessions(ComponentName(app, WatchNotificationListener::class.java))
        } catch (e: SecurityException) {
            emptyList()
        }
        val best = list.firstOrNull { it.playbackState?.state == PlaybackState.STATE_PLAYING } ?: list.firstOrNull()
        if (best?.sessionToken == controller?.sessionToken) return
        controller?.unregisterCallback(callback)
        controller = best
        best?.registerCallback(callback, Bridges.main)
        publish()
    }

    private fun publish() {
        val c = controller
        val md = c?.metadata
        val st = c?.playbackState
        val audio = app.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        val max = audio.getStreamMaxVolume(AudioManager.STREAM_MUSIC).coerceAtLeast(1)
        events.send(
            mapOf(
                "title" to (md?.getString(MediaMetadata.METADATA_KEY_TITLE) ?: ""),
                "artist" to (md?.getString(MediaMetadata.METADATA_KEY_ARTIST) ?: ""),
                "album" to (md?.getString(MediaMetadata.METADATA_KEY_ALBUM) ?: ""),
                "state" to when (st?.state) {
                    PlaybackState.STATE_PLAYING, PlaybackState.STATE_BUFFERING -> "playing"
                    PlaybackState.STATE_PAUSED -> "paused"
                    else -> "stopped"
                },
                "positionMs" to (st?.position ?: 0L),
                "durationMs" to (md?.getLong(MediaMetadata.METADATA_KEY_DURATION) ?: 0L),
                "volume" to audio.getStreamVolume(AudioManager.STREAM_MUSIC) * 100 / max,
            )
        )
    }

    private fun command(name: String) {
        val t = controller?.transportControls
        val audio = app.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        when (name) {
            "play" -> t?.play()
            "pause" -> t?.pause()
            "playPause" -> if (controller?.playbackState?.state == PlaybackState.STATE_PLAYING) t?.pause() else t?.play()
            "next" -> t?.skipToNext()
            "previous" -> t?.skipToPrevious()
            "volumeUp" -> audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_RAISE, 0)
            "volumeDown" -> audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_LOWER, 0)
        }
        if (name.startsWith("volume")) publish()
    }
}

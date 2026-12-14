// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.content.ComponentName
import android.content.Context
import android.media.AudioManager
import android.media.MediaMetadata
import android.media.session.MediaController
import android.media.session.MediaSessionManager
import android.media.session.PlaybackState
import android.os.SystemClock
import android.view.KeyEvent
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
    private var app: Context? = null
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
        app = context.applicationContext
        events.onListen = {
            // The listener may have connected before this engine existed.
            WatchNotificationListener.instance?.let { if (manager == null) listenerReady(it) }
            pickController()
            publish()
        }
        EventChannel(m, "metta_watch/media").setStreamHandler(events)
        MethodChannel(m, "metta_watch/media_ctl").setMethodCallHandler { call, result ->
            if (call.method != "command") return@setMethodCallHandler result.notImplemented()
            command(call.arguments as String)
            result.success(null)
        }
    }

    fun listenerReady(context: Context) {
        if (app == null) app = context.applicationContext
        if (manager != null) return pickController()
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
        val ctx = app ?: return
        val list = try {
            mgr.getActiveSessions(ComponentName(ctx, WatchNotificationListener::class.java))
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
        val ctx = app ?: return
        val c = controller
        val md = c?.metadata
        val st = c?.playbackState
        val audio = ctx.getSystemService(Context.AUDIO_SERVICE) as AudioManager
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
        val ctx = app ?: return
        // Look again: the player that is playing now may not be the one picked before.
        pickController()
        val c = controller
        val t = c?.transportControls
        val audio = ctx.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        when (name) {
            "volumeUp" -> audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_RAISE, 0)
            "volumeDown" -> audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_LOWER, 0)
            else -> if (t != null) {
                when (name) {
                    "play" -> t.play()
                    "pause" -> t.pause()
                    "playPause" -> if (c.playbackState?.state == PlaybackState.STATE_PLAYING) t.pause() else t.play()
                    "next" -> t.skipToNext()
                    "previous" -> t.skipToPrevious()
                }
            } else {
                // No player reachable through its session: press the media key,
                // which the last player that played music still receives.
                val code = when (name) {
                    "play" -> KeyEvent.KEYCODE_MEDIA_PLAY
                    "pause" -> KeyEvent.KEYCODE_MEDIA_PAUSE
                    "playPause" -> KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE
                    "next" -> KeyEvent.KEYCODE_MEDIA_NEXT
                    "previous" -> KeyEvent.KEYCODE_MEDIA_PREVIOUS
                    else -> null
                }
                if (code != null) {
                    val now = SystemClock.uptimeMillis()
                    audio.dispatchMediaKeyEvent(KeyEvent(now, now, KeyEvent.ACTION_DOWN, code, 0))
                    audio.dispatchMediaKeyEvent(KeyEvent(now, now, KeyEvent.ACTION_UP, code, 0))
                }
            }
        }
        if (name.startsWith("volume")) publish()
    }
}

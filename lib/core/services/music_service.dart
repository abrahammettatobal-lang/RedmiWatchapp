// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiMusicService.java), AGPL-3.0-or-later.

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_media.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class MusicService extends WatchService {
  MusicService(super.link, super.events);

  static const cmdGet = 0;
  static const cmdSend = 1;
  static const cmdButton = 2;

  @override
  int get commandType => CommandType.music;

  int _volume = 50;

  static Command build(MediaInfo? m, int volume) {
    final info = MusicInfo(state: 0, volume: volume);
    if (m != null && m.state != PlaybackState.stopped) {
      info
        ..state = m.state == PlaybackState.playing ? 1 : 2
        ..volume = m.volume
        ..track = m.title
        ..artist = m.artist
        ..position = m.position.inSeconds
        ..duration = m.duration.inSeconds;
    }
    return Command(
      type: CommandType.music,
      subtype: cmdSend,
      music: Music(musicInfo: info),
    );
  }

  void sendInfo(MediaInfo? m) {
    if (m != null) _volume = m.volume;
    link.sendCommand(build(m, _volume));
  }

  @override
  void handle(Command cmd) {
    switch (cmd.subtype) {
      case cmdGet:
        emit(const MediaInfoRequested());
      case cmdButton:
        final k = cmd.music.mediaKey;
        final command = switch (k.key) {
          0 => MediaCommand.play,
          1 => MediaCommand.pause,
          3 => MediaCommand.previous,
          4 => MediaCommand.next,
          5 => k.volume > _volume ? MediaCommand.volumeUp : MediaCommand.volumeDown,
          _ => null,
        };
        if (command != null) emit(MediaCommandFromWatch(command));
    }
  }
}

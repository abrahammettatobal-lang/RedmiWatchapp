// SPDX-License-Identifier: AGPL-3.0-or-later
#ifndef RUNNER_WATCH_CHANNELS_H_
#define RUNNER_WATCH_CHANNELS_H_

#include <flutter/flutter_engine.h>

// Registers the platform channels used by lib/platform/channels.dart: media
// controls, Windows notifications, lock, keys, idle time, focus and autostart.
// The PC no longer talks to the watch over Bluetooth: the phone does, and the
// PC is a control panel for the phone (lib/remote/).
void RegisterWatchChannels(flutter::FlutterEngine* engine);

#endif  // RUNNER_WATCH_CHANNELS_H_

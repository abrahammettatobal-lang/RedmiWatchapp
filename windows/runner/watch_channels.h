// SPDX-License-Identifier: AGPL-3.0-or-later
#ifndef RUNNER_WATCH_CHANNELS_H_
#define RUNNER_WATCH_CHANNELS_H_

#include <flutter/binary_messenger.h>
#include <flutter/flutter_engine.h>

#include <functional>

// Registers the platform channels used by lib/platform/channels.dart: media
// controls, Windows notifications, lock, keys, idle time, focus and autostart,
// and the Bluetooth serial port to the watch (spp_channel.cpp) for when the
// PC connects to the watch itself instead of through the phone.
void RegisterWatchChannels(flutter::FlutterEngine* engine);

// Runs fn on the UI thread (Flutter channels must only be used there).
void RunOnUiThread(std::function<void()> fn);

// spp_channel.cpp
void RegisterSpp(flutter::BinaryMessenger* m);

#endif  // RUNNER_WATCH_CHANNELS_H_

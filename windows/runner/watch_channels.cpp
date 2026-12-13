// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Native side of Metta Watch on Windows.
//
// Threading: Flutter channels must be used on the platform (UI) thread.
// Worker threads (WinRT polling) push closures to a queue and
// post WM_APP to a hidden message-only window, whose window procedure runs on
// the UI thread and drains the queue.

// clang-format off
#include <windows.h>
#include <shellapi.h>
#include <shlobj.h>
#include <mmsystem.h>
// clang-format on

#include <flutter/encodable_value.h>
#include <flutter/event_channel.h>
#include <flutter/event_stream_handler_functions.h>
#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Media.Control.h>
#include <winrt/Windows.UI.Notifications.h>
#include <winrt/Windows.UI.Notifications.Management.h>
#include <winrt/Windows.ApplicationModel.h>

#include <atomic>
#include <chrono>
#include <functional>
#include <map>
#include <memory>
#include <mutex>
#include <set>
#include <string>
#include <thread>
#include <vector>

#include "watch_channels.h"

using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;

namespace {

using Sink = std::unique_ptr<flutter::EventSink<EncodableValue>>;

// ---------------------------------------------------------------------------
// UI thread dispatcher

constexpr UINT kRunQueued = WM_APP + 1;
HWND g_window = nullptr;
std::mutex g_queue_mutex;
std::vector<std::function<void()>> g_queue;

void RunOnUi(std::function<void()> fn) {
  {
    std::lock_guard<std::mutex> lock(g_queue_mutex);
    g_queue.push_back(std::move(fn));
  }
  PostMessage(g_window, kRunQueued, 0, 0);
}

LRESULT CALLBACK DispatcherProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
  if (msg == kRunQueued) {
    std::vector<std::function<void()>> work;
    {
      std::lock_guard<std::mutex> lock(g_queue_mutex);
      work.swap(g_queue);
    }
    for (auto& fn : work) fn();
    return 0;
  }
  return DefWindowProc(hwnd, msg, wp, lp);
}

void CreateDispatcher() {
  WNDCLASS wc = {};
  wc.lpfnWndProc = DispatcherProc;
  wc.hInstance = GetModuleHandle(nullptr);
  wc.lpszClassName = L"MettaWatchDispatcher";
  RegisterClass(&wc);
  g_window = CreateWindowEx(0, wc.lpszClassName, L"", 0, 0, 0, 0, 0, HWND_MESSAGE, nullptr, wc.hInstance, nullptr);
}

std::string Utf8(const std::wstring& w) {
  if (w.empty()) return {};
  int n = WideCharToMultiByte(CP_UTF8, 0, w.data(), (int)w.size(), nullptr, 0, nullptr, nullptr);
  std::string s(n, '\0');
  WideCharToMultiByte(CP_UTF8, 0, w.data(), (int)w.size(), s.data(), n, nullptr, nullptr);
  return s;
}

std::wstring Wide(const std::string& s) {
  if (s.empty()) return {};
  int n = MultiByteToWideChar(CP_UTF8, 0, s.data(), (int)s.size(), nullptr, 0);
  std::wstring w(n, L'\0');
  MultiByteToWideChar(CP_UTF8, 0, s.data(), (int)s.size(), w.data(), n);
  return w;
}

std::string Utf8(const winrt::hstring& h) { return winrt::to_string(h); }

template <typename T>
const T* Arg(const EncodableValue* args, const char* key) {
  if (!args) return nullptr;
  auto* map = std::get_if<EncodableMap>(args);
  if (!map) return nullptr;
  auto it = map->find(EncodableValue(key));
  return it == map->end() ? nullptr : std::get_if<T>(&it->second);
}

using Result = std::unique_ptr<flutter::MethodResult<EncodableValue>>;
using Call = flutter::MethodCall<EncodableValue>;

template <typename Handler>
void Method(flutter::BinaryMessenger* m, const char* name, Handler handler) {
  auto ch = new flutter::MethodChannel<EncodableValue>(m, name, &flutter::StandardMethodCodec::GetInstance());
  ch->SetMethodCallHandler(handler);  // channel lives for the whole process
}

void Events(flutter::BinaryMessenger* m, const char* name, Sink* sink, std::function<void()> on_listen = nullptr) {
  auto ch = new flutter::EventChannel<EncodableValue>(m, name, &flutter::StandardMethodCodec::GetInstance());
  ch->SetStreamHandler(std::make_unique<flutter::StreamHandlerFunctions<EncodableValue>>(
      [sink, on_listen](const EncodableValue*, Sink&& events) -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        *sink = std::move(events);
        if (on_listen) on_listen();
        return nullptr;
      },
      [sink](const EncodableValue*) -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        sink->reset();
        return nullptr;
      }));
}

// ---------------------------------------------------------------------------
// Media (metta_watch/media, media_ctl) through Global System Media Transport Controls.
// A worker thread polls every second and sends changes.

namespace wmc = winrt::Windows::Media::Control;
Sink g_media;
std::atomic<bool> g_media_running{false};
std::mutex g_media_cmd_mutex;
std::vector<std::string> g_media_cmds;

int MasterVolumePercent() {
  // Approximation through the wave-out mixer; good enough for the watch slider.
  DWORD v = 0;
  if (waveOutGetVolume(nullptr, &v) != MMSYSERR_NOERROR) return 50;
  return (int)((v & 0xffff) * 100 / 0xffff);
}

void PressKey(WORD vk) {
  INPUT in[2] = {};
  in[0].type = INPUT_KEYBOARD;
  in[0].ki.wVk = vk;
  in[1] = in[0];
  in[1].ki.dwFlags = KEYEVENTF_KEYUP;
  SendInput(2, in, sizeof(INPUT));
}

void MediaWorker() {
  winrt::init_apartment(winrt::apartment_type::multi_threaded);
  std::string last;
  wmc::GlobalSystemMediaTransportControlsSessionManager manager{nullptr};
  try {
    manager = wmc::GlobalSystemMediaTransportControlsSessionManager::RequestAsync().get();
  } catch (...) {
    return;
  }
  while (g_media_running) {
    std::vector<std::string> cmds;
    {
      std::lock_guard<std::mutex> lock(g_media_cmd_mutex);
      cmds.swap(g_media_cmds);
    }
    try {
      auto session = manager.GetCurrentSession();
      for (auto& c : cmds) {
        if (c == "volumeUp") { PressKey(VK_VOLUME_UP); continue; }
        if (c == "volumeDown") { PressKey(VK_VOLUME_DOWN); continue; }
        if (!session) continue;
        if (c == "play") session.TryPlayAsync().get();
        else if (c == "pause") session.TryPauseAsync().get();
        else if (c == "playPause") session.TryTogglePlayPauseAsync().get();
        else if (c == "next") session.TrySkipNextAsync().get();
        else if (c == "previous") session.TrySkipPreviousAsync().get();
      }
      std::string title, artist, album, state = "stopped";
      int64_t pos = 0, dur = 0;
      if (session) {
        auto props = session.TryGetMediaPropertiesAsync().get();
        title = Utf8(props.Title());
        artist = Utf8(props.Artist());
        album = Utf8(props.AlbumTitle());
        auto status = session.GetPlaybackInfo().PlaybackStatus();
        if (status == wmc::GlobalSystemMediaTransportControlsSessionPlaybackStatus::Playing) state = "playing";
        else if (status == wmc::GlobalSystemMediaTransportControlsSessionPlaybackStatus::Paused) state = "paused";
        auto tl = session.GetTimelineProperties();
        pos = std::chrono::duration_cast<std::chrono::milliseconds>(tl.Position()).count();
        dur = std::chrono::duration_cast<std::chrono::milliseconds>(tl.EndTime() - tl.StartTime()).count();
      }
      int vol = MasterVolumePercent();
      std::string key = title + "\x1f" + artist + "\x1f" + state + "\x1f" + std::to_string(vol);
      if (key != last || !cmds.empty()) {
        last = key;
        RunOnUi([=] {
          if (!g_media) return;
          g_media->Success(EncodableValue(EncodableMap{
              {EncodableValue("title"), EncodableValue(title)},
              {EncodableValue("artist"), EncodableValue(artist)},
              {EncodableValue("album"), EncodableValue(album)},
              {EncodableValue("state"), EncodableValue(state)},
              {EncodableValue("positionMs"), EncodableValue(pos)},
              {EncodableValue("durationMs"), EncodableValue(dur)},
              {EncodableValue("volume"), EncodableValue(vol)},
          }));
        });
      }
    } catch (...) {
      // A player went away mid-call; try again next round.
    }
    Sleep(1000);
  }
}

void RegisterMedia(flutter::BinaryMessenger* m) {
  Events(m, "metta_watch/media", &g_media, [] {
    if (!g_media_running.exchange(true)) std::thread(MediaWorker).detach();
  });
  Method(m, "metta_watch/media_ctl", [](const Call& call, Result result) {
    auto* cmd = std::get_if<std::string>(call.arguments());
    if (call.method_name() != "command" || !cmd) return result->NotImplemented();
    {
      std::lock_guard<std::mutex> lock(g_media_cmd_mutex);
      g_media_cmds.push_back(*cmd);
    }
    if (!g_media_running.exchange(true)) std::thread(MediaWorker).detach();
    result->Success();
  });
}

// ---------------------------------------------------------------------------
// Windows notifications (metta_watch/notifications, notifications_ctl).
// UserNotificationListener only works when the app has package identity
// (installed as MSIX). Without it hasAccess answers false and nothing is sent.

namespace wun = winrt::Windows::UI::Notifications;
Sink g_notifications;
std::atomic<bool> g_notif_running{false};

bool HasPackageIdentity() {
  try {
    return !winrt::Windows::ApplicationModel::Package::Current().Id().Name().empty();
  } catch (...) {
    return false;
  }
}

bool NotificationAccess() {
  if (!HasPackageIdentity()) return false;
  try {
    return wun::Management::UserNotificationListener::Current().GetAccessStatus() ==
           wun::Management::UserNotificationListenerAccessStatus::Allowed;
  } catch (...) {
    return false;
  }
}

void NotificationWorker() {
  winrt::init_apartment(winrt::apartment_type::multi_threaded);
  std::set<uint32_t> seen;
  bool first = true;
  while (g_notif_running) {
    try {
      if (NotificationAccess()) {
        auto list = wun::Management::UserNotificationListener::Current()
                        .GetNotificationsAsync(wun::NotificationKinds::Toast)
                        .get();
        std::set<uint32_t> now;
        for (auto const& n : list) {
          now.insert(n.Id());
          if (seen.count(n.Id()) || first) continue;  // don't replay what was already there
          std::string app_id, app_name, title, body;
          try {
            app_name = Utf8(n.AppInfo().DisplayInfo().DisplayName());
            app_id = Utf8(n.AppInfo().AppUserModelId());
          } catch (...) {
            app_name = "Windows";
            app_id = "windows";
          }
          auto binding = n.Notification().Visual().GetBinding(wun::KnownNotificationBindings::ToastGeneric());
          if (binding) {
            auto texts = binding.GetTextElements();
            if (texts.Size() > 0) title = Utf8(texts.GetAt(0).Text());
            for (uint32_t i = 1; i < texts.Size(); i++) {
              if (!body.empty()) body += "\n";
              body += Utf8(texts.GetAt(i).Text());
            }
          }
          int64_t when = std::chrono::duration_cast<std::chrono::milliseconds>(
                             winrt::clock::to_sys(n.CreationTime()).time_since_epoch())
                             .count();
          std::string key = std::to_string(n.Id());
          RunOnUi([=] {
            if (!g_notifications) return;
            g_notifications->Success(EncodableValue(EncodableMap{
                {EncodableValue("key"), EncodableValue(key)},
                {EncodableValue("appId"), EncodableValue(app_id)},
                {EncodableValue("appName"), EncodableValue(app_name)},
                {EncodableValue("title"), EncodableValue(title)},
                {EncodableValue("body"), EncodableValue(body)},
                {EncodableValue("when"), EncodableValue(when)},
                {EncodableValue("ongoing"), EncodableValue(false)},
            }));
          });
        }
        for (auto id : seen) {
          if (now.count(id)) continue;
          std::string key = std::to_string(id);
          RunOnUi([key] {
            if (g_notifications)
              g_notifications->Success(EncodableValue(EncodableMap{
                  {EncodableValue("removed"), EncodableValue(true)}, {EncodableValue("key"), EncodableValue(key)}}));
          });
        }
        seen.swap(now);
        first = false;
      }
    } catch (...) {
    }
    Sleep(2000);
  }
}

void RegisterNotifications(flutter::BinaryMessenger* m) {
  Events(m, "metta_watch/notifications", &g_notifications, [] {
    if (!g_notif_running.exchange(true)) std::thread(NotificationWorker).detach();
  });
  Method(m, "metta_watch/notifications_ctl", [](const Call& call, Result result) {
    const auto& name = call.method_name();
    if (name == "hasAccess") {
      result->Success(EncodableValue(NotificationAccess()));
    } else if (name == "requestAccess") {
      if (!HasPackageIdentity()) return result->Success(EncodableValue(false));
      std::shared_ptr<flutter::MethodResult<EncodableValue>> shared(result.release());
      try {
        // Must be called from the UI thread; it shows the system prompt.
        auto op = wun::Management::UserNotificationListener::Current().RequestAccessAsync();
        op.Completed([shared](auto const& async, auto) {
          bool ok = async.GetResults() == wun::Management::UserNotificationListenerAccessStatus::Allowed;
          RunOnUi([shared, ok] { shared->Success(EncodableValue(ok)); });
        });
      } catch (...) {
        shared->Success(EncodableValue(false));
      }
    } else if (name == "dismiss") {
      auto* key = Arg<std::string>(call.arguments(), "key");
      if (key && NotificationAccess()) {
        try {
          wun::Management::UserNotificationListener::Current().RemoveNotification(std::stoul(*key));
        } catch (...) {
        }
      }
      result->Success();
    } else if (name == "reply") {
      result->Success(EncodableValue(false));  // Windows has no API to answer another app's toast
    } else {
      result->NotImplemented();
    }
  });
}

// ---------------------------------------------------------------------------
// System (metta_watch/system)

const wchar_t kRunKey[] = L"Software\\Microsoft\\Windows\\CurrentVersion\\Run";
const wchar_t kRunValue[] = L"MettaWatch";

bool SetAutostart(bool on) {
  HKEY key;
  if (RegOpenKeyEx(HKEY_CURRENT_USER, kRunKey, 0, KEY_SET_VALUE, &key) != ERROR_SUCCESS) return false;
  LONG r;
  if (on) {
    wchar_t path[MAX_PATH];
    GetModuleFileName(nullptr, path, MAX_PATH);
    std::wstring cmd = L"\"" + std::wstring(path) + L"\" --minimized";
    r = RegSetValueEx(key, kRunValue, 0, REG_SZ, reinterpret_cast<const BYTE*>(cmd.c_str()),
                      (DWORD)((cmd.size() + 1) * sizeof(wchar_t)));
  } else {
    r = RegDeleteValue(key, kRunValue);
    if (r == ERROR_FILE_NOT_FOUND) r = ERROR_SUCCESS;
  }
  RegCloseKey(key);
  return r == ERROR_SUCCESS;
}

void SendNamedKey(const std::string& k) {
  WORD vk = 0;
  if (k == "Right") vk = VK_RIGHT;
  else if (k == "Left") vk = VK_LEFT;
  else if (k == "Space") vk = VK_SPACE;
  else if (k.size() == 1) vk = (WORD)(VkKeyScanA(k[0]) & 0xff);
  if (vk) PressKey(vk);
}

bool FocusModeOn() {
  QUERY_USER_NOTIFICATION_STATE s;
  if (FAILED(SHQueryUserNotificationState(&s))) return false;
  // Focus assist, presentation mode or a full-screen app.
  return s == QUNS_QUIET_TIME || s == QUNS_PRESENTATION_MODE || s == QUNS_BUSY || s == QUNS_RUNNING_D3D_FULL_SCREEN;
}

void RegisterSystem(flutter::BinaryMessenger* m) {
  Method(m, "metta_watch/system", [](const Call& call, Result result) {
    const auto& name = call.method_name();
    if (name == "lock") {
      LockWorkStation();
      result->Success();
    } else if (name == "sendKey") {
      if (auto* k = std::get_if<std::string>(call.arguments())) SendNamedKey(*k);
      result->Success();
    } else if (name == "idleSeconds") {
      LASTINPUTINFO li = {sizeof(li)};
      GetLastInputInfo(&li);
      result->Success(EncodableValue((int32_t)((GetTickCount() - li.dwTime) / 1000)));
    } else if (name == "focusMode") {
      result->Success(EncodableValue(FocusModeOn()));
    } else if (name == "autostart") {
      auto* on = std::get_if<bool>(call.arguments());
      if (!on || !SetAutostart(*on)) return result->Error("registry", "No pude cambiar el inicio automático.");
      result->Success();
    } else if (name == "startRinging") {
      // "Find my phone" from the watch: loop the system alarm sound.
      PlaySound(L"SystemExclamation", nullptr, SND_ALIAS | SND_ASYNC | SND_LOOP);
      result->Success();
    } else if (name == "stopRinging") {
      PlaySound(nullptr, nullptr, 0);
      result->Success();
    } else if (name == "background") {
      result->Success();  // the window keeps running in the tray/taskbar
    } else {
      result->NotImplemented();
    }
  });
}

}  // namespace

void RunOnUiThread(std::function<void()> fn) { RunOnUi(std::move(fn)); }

void RegisterWatchChannels(flutter::FlutterEngine* engine) {
  CreateDispatcher();
  auto* m = engine->messenger();
  RegisterMedia(m);
  RegisterNotifications(m);
  RegisterSystem(m);
  RegisterSpp(m);
}

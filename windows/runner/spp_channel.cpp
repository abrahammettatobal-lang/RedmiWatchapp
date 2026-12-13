// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Bluetooth Classic serial port (RFCOMM) to the watch on Windows, for the
// "without phone" mode: metta_watch/spp, spp_data and spp_state, the same
// channels as android/.../SppBridge.kt. The watch has to be paired in
// Windows Settings > Bluetooth first.

// clang-format off
#include <winsock2.h>
#include <ws2bth.h>
#include <windows.h>
#include <bluetoothapis.h>
// clang-format on

#include <flutter/encodable_value.h>
#include <flutter/event_channel.h>
#include <flutter/event_stream_handler_functions.h>
#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <atomic>
#include <cstdio>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <vector>

#include "watch_channels.h"

using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;

namespace {

using Sink = std::unique_ptr<flutter::EventSink<EncodableValue>>;
using Result = std::unique_ptr<flutter::MethodResult<EncodableValue>>;
using SharedResult = std::shared_ptr<flutter::MethodResult<EncodableValue>>;

Sink g_data;
Sink g_state;
std::mutex g_sock_mutex;
SOCKET g_sock = INVALID_SOCKET;
std::atomic<uint64_t> g_generation{0};

std::string Utf8(const wchar_t* w) {
  int n = WideCharToMultiByte(CP_UTF8, 0, w, -1, nullptr, 0, nullptr, nullptr);
  if (n <= 1) return {};
  std::string s(n - 1, '\0');
  WideCharToMultiByte(CP_UTF8, 0, w, -1, s.data(), n, nullptr, nullptr);
  return s;
}

std::string FormatAddress(BTH_ADDR a) {
  char buf[18];
  snprintf(buf, sizeof(buf), "%02X:%02X:%02X:%02X:%02X:%02X", (int)((a >> 40) & 0xff), (int)((a >> 32) & 0xff),
           (int)((a >> 24) & 0xff), (int)((a >> 16) & 0xff), (int)((a >> 8) & 0xff), (int)(a & 0xff));
  return buf;
}

bool ParseAddress(const std::string& s, BTH_ADDR* out) {
  unsigned int b[6];
  if (sscanf_s(s.c_str(), "%x:%x:%x:%x:%x:%x", &b[0], &b[1], &b[2], &b[3], &b[4], &b[5]) != 6) return false;
  BTH_ADDR a = 0;
  for (int i = 0; i < 6; i++) a = (a << 8) | (b[i] & 0xff);
  *out = a;
  return true;
}

bool ParseGuid(const std::string& s, GUID* out) {
  unsigned long d1;
  unsigned int d2, d3, d4[8];
  if (sscanf_s(s.c_str(), "%8lx-%4x-%4x-%2x%2x-%2x%2x%2x%2x%2x%2x", &d1, &d2, &d3, &d4[0], &d4[1], &d4[2], &d4[3],
               &d4[4], &d4[5], &d4[6], &d4[7]) != 11)
    return false;
  out->Data1 = d1;
  out->Data2 = (unsigned short)d2;
  out->Data3 = (unsigned short)d3;
  for (int i = 0; i < 8; i++) out->Data4[i] = (unsigned char)d4[i];
  return true;
}

std::string WsaText(int code) {
  switch (code) {
    case WSAETIMEDOUT:
      return "el reloj no respondió (¿está cerca y con el Bluetooth prendido?)";
    case WSAECONNREFUSED:
      return "el reloj rechazó la conexión (¿lo tiene conectado otro teléfono?)";
    case WSAEHOSTDOWN:
    case WSAEHOSTUNREACH:
      return "no encuentro el reloj (¿está cerca?)";
    case WSAENETDOWN:
      return "el Bluetooth de la PC está apagado";
    case WSAEACCES:
      return "Windows no dejó abrir el puerto serie del reloj";
    default:
      return "error " + std::to_string(code);
  }
}

void SendState(bool up) {
  RunOnUiThread([up] {
    if (g_state) g_state->Success(EncodableValue(up));
  });
}

void CloseSocket() {
  SOCKET s;
  {
    std::lock_guard<std::mutex> lock(g_sock_mutex);
    s = g_sock;
    g_sock = INVALID_SOCKET;
  }
  if (s != INVALID_SOCKET) {
    shutdown(s, SD_BOTH);
    closesocket(s);
    SendState(false);
  }
}

EncodableList Bonded() {
  EncodableList out;
  BLUETOOTH_DEVICE_SEARCH_PARAMS p = {sizeof(p)};
  p.fReturnAuthenticated = TRUE;
  p.fReturnRemembered = TRUE;
  p.fReturnConnected = TRUE;
  p.fReturnUnknown = FALSE;
  p.fIssueInquiry = FALSE;
  BLUETOOTH_DEVICE_INFO info = {sizeof(info)};
  HBLUETOOTH_DEVICE_FIND f = BluetoothFindFirstDevice(&p, &info);
  if (!f) return out;
  do {
    std::string name = Utf8(info.szName);
    std::string id = FormatAddress(info.Address.ullLong);
    out.push_back(EncodableValue(EncodableMap{
        {EncodableValue("id"), EncodableValue(id)},
        {EncodableValue("name"), EncodableValue(name.empty() ? id : name)},
    }));
    info = {sizeof(info)};
  } while (BluetoothFindNextDevice(f, &info));
  BluetoothFindDeviceClose(f);
  return out;
}

void ReadLoop(SOCKET s, uint64_t gen) {
  std::vector<uint8_t> buf(4096);
  while (true) {
    int n = recv(s, reinterpret_cast<char*>(buf.data()), (int)buf.size(), 0);
    if (n <= 0) break;
    std::vector<uint8_t> chunk(buf.begin(), buf.begin() + n);
    RunOnUiThread([chunk = std::move(chunk)] {
      if (g_data) g_data->Success(EncodableValue(chunk));
    });
  }
  if (g_generation == gen) CloseSocket();
}

void Connect(std::string id, std::string uuid, SharedResult result) {
  CloseSocket();
  uint64_t gen = ++g_generation;
  BTH_ADDR addr;
  if (!ParseAddress(id, &addr)) {
    RunOnUiThread([result, id] { result->Error("connect", "La dirección del reloj no es válida (" + id + ")."); });
    return;
  }
  GUID service;
  if (!ParseGuid(uuid, &service)) {
    RunOnUiThread([result] { result->Error("connect", "El UUID del puerto serie no es válido."); });
    return;
  }
  // Like Android: by the service UUID first, then channel 1 directly.
  std::vector<std::string> errors;
  for (int attempt = 0; attempt < 2; attempt++) {
    SOCKET s = socket(AF_BTH, SOCK_STREAM, BTHPROTO_RFCOMM);
    if (s == INVALID_SOCKET) {
      int e = WSAGetLastError();
      RunOnUiThread([result, e] {
        result->Error("connect", "Esta PC no tiene Bluetooth o está apagado (" + WsaText(e) + ").");
      });
      return;
    }
    SOCKADDR_BTH sa = {};
    sa.addressFamily = AF_BTH;
    sa.btAddr = addr;
    if (attempt == 0) {
      sa.serviceClassId = service;
      sa.port = 0;
    } else {
      sa.port = 1;
    }
    if (connect(s, reinterpret_cast<SOCKADDR*>(&sa), sizeof(sa)) == 0) {
      if (gen != g_generation) {
        closesocket(s);
        return;
      }
      {
        std::lock_guard<std::mutex> lock(g_sock_mutex);
        g_sock = s;
      }
      SendState(true);
      RunOnUiThread([result] { result->Success(); });
      ReadLoop(s, gen);
      return;
    }
    errors.push_back((attempt == 0 ? "por servicio: " : "canal 1: ") + WsaText(WSAGetLastError()));
    closesocket(s);
    Sleep(400);
  }
  std::string detail = "No pude abrir el puerto serie del reloj (" + errors[0] + "; " + errors[1] +
                       "). Revisa que esté emparejado en Configuración > Bluetooth de Windows y que el "
                       "teléfono no esté conectado a él.";
  RunOnUiThread([result, detail] { result->Error("connect", detail); });
}

void Events(flutter::BinaryMessenger* m, const char* name, Sink* sink) {
  auto ch = new flutter::EventChannel<EncodableValue>(m, name, &flutter::StandardMethodCodec::GetInstance());
  ch->SetStreamHandler(std::make_unique<flutter::StreamHandlerFunctions<EncodableValue>>(
      [sink](const EncodableValue*, Sink&& events) -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        *sink = std::move(events);
        return nullptr;
      },
      [sink](const EncodableValue*) -> std::unique_ptr<flutter::StreamHandlerError<EncodableValue>> {
        sink->reset();
        return nullptr;
      }));
}

const std::string* StrArg(const EncodableValue* args, const char* key) {
  if (!args) return nullptr;
  auto* map = std::get_if<EncodableMap>(args);
  if (!map) return nullptr;
  auto it = map->find(EncodableValue(key));
  return it == map->end() ? nullptr : std::get_if<std::string>(&it->second);
}

}  // namespace

void RegisterSpp(flutter::BinaryMessenger* m) {
  WSADATA wsa;
  WSAStartup(MAKEWORD(2, 2), &wsa);
  Events(m, "metta_watch/spp_data", &g_data);
  Events(m, "metta_watch/spp_state", &g_state);
  auto ch = new flutter::MethodChannel<EncodableValue>(m, "metta_watch/spp", &flutter::StandardMethodCodec::GetInstance());
  ch->SetMethodCallHandler([](const flutter::MethodCall<EncodableValue>& call, Result result) {
    const auto& name = call.method_name();
    if (name == "bonded") {
      result->Success(EncodableValue(Bonded()));
    } else if (name == "connect") {
      auto* id = StrArg(call.arguments(), "id");
      auto* uuid = StrArg(call.arguments(), "uuid");
      if (!id || !uuid) return result->Error("connect", "Falta el reloj.");
      SharedResult shared(result.release());
      std::thread(Connect, *id, *uuid, shared).detach();
    } else if (name == "write") {
      auto* bytes = std::get_if<std::vector<uint8_t>>(call.arguments());
      if (!bytes) return result->Error("write", "Sin datos.");
      SOCKET s;
      {
        std::lock_guard<std::mutex> lock(g_sock_mutex);
        s = g_sock;
      }
      if (s == INVALID_SOCKET) return result->Error("write", "El reloj no está conectado.");
      size_t sent = 0;
      while (sent < bytes->size()) {
        int n = send(s, reinterpret_cast<const char*>(bytes->data() + sent), (int)(bytes->size() - sent), 0);
        if (n == SOCKET_ERROR) return result->Error("write", "Se cortó la conexión con el reloj.");
        sent += (size_t)n;
      }
      result->Success();
    } else if (name == "disconnect") {
      ++g_generation;
      CloseSocket();
      result->Success();
    } else {
      result->NotImplemented();
    }
  });
}

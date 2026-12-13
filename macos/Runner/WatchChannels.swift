// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Native side of Zinarix Watch on macOS, the same channels as Windows:
//   metta_watch/spp, spp_data, spp_state   Bluetooth Classic RFCOMM to the watch (IOBluetooth)
//   metta_watch/notifications(_ctl)        the Mac's notifications, read from the Notification
//                                          Center database (needs Full Disk Access)
//   metta_watch/system                     lock, ring, idle time, key presses, start at login
//
// IOBluetooth and Flutter channels both run on the main thread here.

import Cocoa
import CoreGraphics
import FlutterMacOS
import IOBluetooth
import ServiceManagement
import SQLite3

enum WatchChannels {
  private static var spp: SppChannel?
  private static var notifications: MacNotifications?
  private static var system: SystemChannel?

  static func register(_ messenger: FlutterBinaryMessenger) {
    spp = SppChannel(messenger)
    notifications = MacNotifications(messenger)
    system = SystemChannel(messenger)
  }
}

/// An event channel's sink; `started` runs when Dart starts listening.
final class EventSink: NSObject, FlutterStreamHandler {
  private var sink: FlutterEventSink?
  var started: (() -> Void)?

  init(_ name: String, _ messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterEventChannel(name: name, binaryMessenger: messenger).setStreamHandler(self)
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    sink = events
    started?()
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    sink = nil
    return nil
  }

  func send(_ value: Any) {
    if Thread.isMainThread {
      sink?(value)
    } else {
      DispatchQueue.main.async { self.sink?(value) }
    }
  }
}

// MARK: - Bluetooth Classic serial port

final class SppChannel: NSObject, IOBluetoothRFCOMMChannelDelegate {
  private let data: EventSink
  private let state: EventSink
  private var device: IOBluetoothDevice?
  private var channel: IOBluetoothRFCOMMChannel?
  private var pending: FlutterResult?
  private var wanted: IOBluetoothSDPUUID?
  private var triedFallback = false

  init(_ messenger: FlutterBinaryMessenger) {
    data = EventSink("metta_watch/spp_data", messenger)
    state = EventSink("metta_watch/spp_state", messenger)
    super.init()
    FlutterMethodChannel(name: "metta_watch/spp", binaryMessenger: messenger).setMethodCallHandler {
      [weak self] call, result in
      self?.handle(call, result)
    }
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    switch call.method {
    case "bonded":
      let paired = (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? []
      result(
        paired.compactMap { d -> [String: Any]? in
          guard let a = d.addressString else { return nil }
          return ["id": Self.colonAddress(a), "name": d.name ?? a]
        })
    case "connect":
      guard let args = call.arguments as? [String: Any], let id = args["id"] as? String else {
        result(FlutterError(code: "args", message: "Falta el reloj", details: nil))
        return
      }
      connect(id, uuid: (args["uuid"] as? String) ?? "00001101-0000-1000-8000-00805f9b34fb", result)
    case "write":
      guard let bytes = call.arguments as? FlutterStandardTypedData else {
        result(nil)
        return
      }
      write(bytes.data, result)
    case "disconnect":
      close()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// IOBluetooth writes addresses as aa-bb-cc-dd-ee-ff; the app uses AA:BB:CC:DD:EE:FF.
  static func colonAddress(_ s: String) -> String {
    s.replacingOccurrences(of: "-", with: ":").uppercased()
  }

  static func sdpUuid(_ s: String) -> IOBluetoothSDPUUID? {
    let hex = s.replacingOccurrences(of: "-", with: "")
    guard hex.count == 32 else { return nil }
    var bytes = [UInt8]()
    var i = hex.startIndex
    while i < hex.endIndex {
      let j = hex.index(i, offsetBy: 2)
      guard let b = UInt8(hex[i..<j], radix: 16) else { return nil }
      bytes.append(b)
      i = j
    }
    return IOBluetoothSDPUUID(bytes: bytes, length: 16)
  }

  private func connect(_ id: String, uuid: String, _ result: @escaping FlutterResult) {
    close()
    let address = id.replacingOccurrences(of: ":", with: "-").lowercased()
    guard let dev = IOBluetoothDevice(addressString: address) else {
      result(FlutterError(code: "device", message: "No encuentro el reloj en el Bluetooth de la Mac", details: nil))
      return
    }
    device = dev
    pending = result
    wanted = Self.sdpUuid(uuid)
    triedFallback = false
    if let ch = cachedChannel(dev) {
      open(dev, ch)
    } else if dev.performSDPQuery(self) != kIOReturnSuccess {
      open(dev, 1)
    }
  }

  /// Called by IOBluetooth when the service query that connect started ends.
  @objc func sdpQueryComplete(_ dev: IOBluetoothDevice!, status: IOReturn) {
    guard let dev, dev === device, pending != nil else { return }
    open(dev, cachedChannel(dev) ?? 1)
  }

  private func cachedChannel(_ dev: IOBluetoothDevice) -> BluetoothRFCOMMChannelID? {
    let ids = [wanted, IOBluetoothSDPUUID(uuid16: 0x1101)].compactMap { $0 }
    for uuid in ids {
      guard let record = dev.getServiceRecord(for: uuid) else { continue }
      var ch: BluetoothRFCOMMChannelID = 0
      if record.getRFCOMMChannelID(&ch) == kIOReturnSuccess { return ch }
    }
    return nil
  }

  private func open(_ dev: IOBluetoothDevice, _ id: BluetoothRFCOMMChannelID) {
    var ch: IOBluetoothRFCOMMChannel?
    let r = dev.openRFCOMMChannelAsync(&ch, withChannelID: id, delegate: self)
    if r != kIOReturnSuccess {
      fail(Self.text(r))
      return
    }
    channel = ch
  }

  func rfcommChannelOpenComplete(_ rfcommChannel: IOBluetoothRFCOMMChannel!, status error: IOReturn) {
    guard pending != nil else { return }
    if error == kIOReturnSuccess {
      channel = rfcommChannel
      state.send(true)
      pending?(nil)
      pending = nil
    } else {
      channel = nil
      fail(Self.text(error))
    }
  }

  func rfcommChannelData(
    _ rfcommChannel: IOBluetoothRFCOMMChannel!, data dataPointer: UnsafeMutableRawPointer!, length dataLength: Int
  ) {
    guard let dataPointer, dataLength > 0 else { return }
    data.send(FlutterStandardTypedData(bytes: Data(bytes: dataPointer, count: dataLength)))
  }

  func rfcommChannelClosed(_ rfcommChannel: IOBluetoothRFCOMMChannel!) {
    if pending != nil {
      channel = nil
      fail("el reloj cerró la conexión (¿lo tiene conectado el teléfono?)")
      return
    }
    if rfcommChannel === channel {
      channel = nil
      state.send(false)
    }
  }

  private func fail(_ why: String) {
    let r = pending
    pending = nil
    device?.closeConnection()
    r?(FlutterError(code: "connect", message: "No pude conectar con el reloj: \(why)", details: nil))
  }

  /// IOKit's error codes; their C macros don't reach Swift.
  private static func iokit(_ code: UInt32) -> IOReturn { IOReturn(bitPattern: 0xE000_0000 | code) }

  static func text(_ r: IOReturn) -> String {
    switch r {
    case iokit(0x2E2), iokit(0x2C1):
      return "la Mac no le dio permiso de Bluetooth a Zinarix Watch (Ajustes del Sistema > Privacidad y seguridad > Bluetooth)"
    case iokit(0x2D6):
      return "el reloj no respondió (¿está cerca y con el Bluetooth prendido?)"
    case iokit(0x2C0), iokit(0x2F0):
      return "no encuentro el reloj (¿está cerca?)"
    case iokit(0x2CD), iokit(0x2D1):
      return "el Bluetooth de la Mac está apagado"
    default:
      return "error 0x" + String(UInt32(bitPattern: r), radix: 16)
    }
  }

  private func write(_ bytes: Data, _ result: @escaping FlutterResult) {
    guard let ch = channel, ch.isOpen() else {
      result(FlutterError(code: "closed", message: "El reloj no está conectado", details: nil))
      return
    }
    let mtu = max(Int(ch.getMTU()), 1)
    var buffer = [UInt8](bytes)
    var offset = 0
    while offset < buffer.count {
      let n = min(mtu, buffer.count - offset)
      let r = buffer.withUnsafeMutableBytes { raw -> IOReturn in
        ch.writeSync(raw.baseAddress!.advanced(by: offset), length: UInt16(n))
      }
      if r != kIOReturnSuccess {
        result(FlutterError(code: "write", message: "No pude mandar datos al reloj: \(Self.text(r))", details: nil))
        return
      }
      offset += n
    }
    result(nil)
  }

  private func close() {
    let wasOpen = channel != nil
    channel?.setDelegate(nil)
    channel?.close()
    channel = nil
    device?.closeConnection()
    device = nil
    if wasOpen { state.send(false) }
  }
}

// MARK: - The Mac's notifications

/// macOS has no API to read other apps' notifications. Notification Center
/// keeps them in a SQLite database that the app can read once it has Full
/// Disk Access; it looks at it every two seconds.
final class MacNotifications {
  private let events: EventSink
  private var timer: Timer?
  private var seen = Set<Int64>()
  private var first = true
  private var names = [String: String]()

  init(_ messenger: FlutterBinaryMessenger) {
    events = EventSink("metta_watch/notifications", messenger)
    events.started = { [weak self] in self?.start() }
    FlutterMethodChannel(name: "metta_watch/notifications_ctl", binaryMessenger: messenger).setMethodCallHandler {
      [weak self] call, result in
      switch call.method {
      case "hasAccess":
        result(self?.hasAccess() ?? false)
      case "requestAccess":
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
          NSWorkspace.shared.open(url)
        }
        result(self?.hasAccess() ?? false)
      case "listenerConnected":
        result(true)
      case "rebind", "dismiss":
        result(nil)
      case "reply":
        result(false)  // macOS can't answer another app's notification
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// macOS 15 moved the database into a group container.
  static var dbPath: String {
    if ProcessInfo.processInfo.operatingSystemVersion.majorVersion >= 15 {
      return FileManager.default.homeDirectoryForCurrentUser.path
        + "/Library/Group Containers/group.com.apple.usernoted/db2/db"
    }
    // Older: $(getconf DARWIN_USER_DIR), the folder next to the temp folder.
    let user = (NSTemporaryDirectory() as NSString).deletingLastPathComponent
    return user + "/0/com.apple.notificationcenter/db2/db"
  }

  private func start() {
    guard timer == nil else { return }
    let t = Timer(timeInterval: 2, repeats: true) { [weak self] _ in self?.poll() }
    RunLoop.main.add(t, forMode: .common)
    timer = t
    poll()
  }

  func hasAccess() -> Bool {
    query("SELECT rec_id FROM record LIMIT 1") { _ in }
  }

  /// Runs [sql] read-only; false when the database can't be opened or read.
  @discardableResult
  private func query(_ sql: String, _ row: (OpaquePointer) -> Void) -> Bool {
    var db: OpaquePointer?
    guard sqlite3_open_v2(Self.dbPath, &db, SQLITE_OPEN_READONLY, nil) == SQLITE_OK, let db else {
      sqlite3_close(db)
      return false
    }
    defer { sqlite3_close(db) }
    sqlite3_busy_timeout(db, 500)
    var st: OpaquePointer?
    guard sqlite3_prepare_v2(db, sql, -1, &st, nil) == SQLITE_OK, let st else { return false }
    defer { sqlite3_finalize(st) }
    while true {
      let r = sqlite3_step(st)
      if r == SQLITE_ROW {
        row(st)
      } else {
        return r == SQLITE_DONE
      }
    }
  }

  private func poll() {
    var now = Set<Int64>()
    var fresh = [[String: Any]]()
    let ok = query(
      "SELECT r.rec_id, a.identifier, r.data, r.delivered_date FROM record r "
        + "LEFT JOIN app a ON a.app_id = r.app_id ORDER BY r.rec_id"
    ) { st in
      let id = sqlite3_column_int64(st, 0)
      now.insert(id)
      if first || seen.contains(id) { return }
      if let n = parse(st, id) { fresh.append(n) }
    }
    guard ok else { return }
    for n in fresh { events.send(n) }
    for id in seen where !now.contains(id) {
      events.send(["removed": true, "key": "mac-\(id)"])
    }
    seen = now
    first = false
  }

  private func parse(_ st: OpaquePointer, _ id: Int64) -> [String: Any]? {
    var appId = sqlite3_column_text(st, 1).map { String(cString: $0) } ?? ""
    guard let blob = sqlite3_column_blob(st, 2) else { return nil }
    let bytes = Data(bytes: blob, count: Int(sqlite3_column_bytes(st, 2)))
    guard let plist = try? PropertyListSerialization.propertyList(from: bytes, format: nil) as? [String: Any]
    else { return nil }
    if let a = plist["app"] as? String, !a.isEmpty { appId = a }
    if appId.isEmpty || appId == Bundle.main.bundleIdentifier { return nil }
    let req = plist["req"] as? [String: Any] ?? [:]
    let title = (req["titl"] as? String) ?? ""
    let subtitle = (req["subt"] as? String) ?? ""
    var body = (req["body"] as? String) ?? ""
    if !subtitle.isEmpty { body = body.isEmpty ? subtitle : subtitle + "\n" + body }
    let delivered = sqlite3_column_double(st, 3)
    let when = delivered > 0 ? (delivered + 978_307_200) * 1000 : Date().timeIntervalSince1970 * 1000
    return [
      "key": "mac-\(id)",
      "appId": appId,
      "appName": appName(appId),
      "title": title,
      "body": body,
      "when": Int64(when),
      "ongoing": false,
    ]
  }

  private func appName(_ bundleId: String) -> String {
    if let n = names[bundleId] { return n }
    var name = bundleId
    if let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleId) {
      name = FileManager.default.displayName(atPath: url.path)
      if name.hasSuffix(".app") { name = String(name.dropLast(4)) }
    }
    names[bundleId] = name
    return name
  }
}

// MARK: - System

final class SystemChannel {
  private var ringing: NSSound?

  init(_ messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "metta_watch/system", binaryMessenger: messenger).setMethodCallHandler {
      [weak self] call, result in
      self?.handle(call, result)
    }
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    switch call.method {
    case "lock":
      // Turns the screen off; the Mac asks for the password when it comes back.
      let p = Process()
      p.executableURL = URL(fileURLWithPath: "/usr/bin/pmset")
      p.arguments = ["displaysleepnow"]
      try? p.run()
      result(nil)
    case "sendKey":
      if let k = call.arguments as? String { Self.press(k) }
      result(nil)
    case "idleSeconds":
      let types: [CGEventType] = [.mouseMoved, .keyDown, .leftMouseDown, .rightMouseDown, .scrollWheel]
      let idle = types.map { CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: $0) }.min() ?? 0
      result(Int(idle))
    case "focusMode":
      result(false)
    case "autostart":
      let on = (call.arguments as? Bool) ?? false
      if #available(macOS 13.0, *) {
        do {
          if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
          result(nil)
        } catch {
          result(FlutterError(code: "autostart", message: "No pude cambiar el inicio automático.", details: nil))
        }
      } else {
        result(FlutterError(code: "autostart", message: "Necesita macOS 13 o más nuevo.", details: nil))
      }
    case "startRinging":
      ringing?.stop()
      ringing = NSSound(named: NSSound.Name("Glass"))
      ringing?.loops = true
      ringing?.play()
      result(nil)
    case "stopRinging":
      ringing?.stop()
      ringing = nil
      result(nil)
    case "timeZoneId":
      result(TimeZone.current.identifier)
    case "utcOffsetMinutes":
      result(TimeZone.current.secondsFromGMT() / 60)
    case "background":
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// Watch shortcuts: arrows, space or one character. macOS asks for
  /// Accessibility permission the first time.
  static func press(_ key: String) {
    let codes: [String: CGKeyCode] = ["Right": 124, "Left": 123, "Space": 49]
    let src = CGEventSource(stateID: .hidSystemState)
    var down: CGEvent?
    var up: CGEvent?
    if let code = codes[key] {
      down = CGEvent(keyboardEventSource: src, virtualKey: code, keyDown: true)
      up = CGEvent(keyboardEventSource: src, virtualKey: code, keyDown: false)
    } else if key.count == 1 {
      var chars = Array(key.utf16)
      down = CGEvent(keyboardEventSource: src, virtualKey: 0, keyDown: true)
      up = CGEvent(keyboardEventSource: src, virtualKey: 0, keyDown: false)
      down?.keyboardSetUnicodeString(stringLength: chars.count, unicodeString: &chars)
      up?.keyboardSetUnicodeString(stringLength: chars.count, unicodeString: &chars)
    }
    down?.post(tap: .cghidEventTap)
    up?.post(tap: .cghidEventTap)
  }
}

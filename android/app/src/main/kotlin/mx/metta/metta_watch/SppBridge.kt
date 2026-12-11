// SPDX-License-Identifier: AGPL-3.0-or-later
package mx.metta.metta_watch

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.util.UUID
import java.util.concurrent.Executors

/**
 * Bluetooth Classic RFCOMM (SPP) link to the Redmi Watch 6.
 * metta_watch/spp: bonded, connect {id, uuid}, write bytes, disconnect.
 * metta_watch/spp_data: bytes from the watch. metta_watch/spp_state: link up/down.
 */
object SppBridge {
    private val data = Sink()
    private val state = Sink()
    private lateinit var app: Context
    private val io = Executors.newSingleThreadExecutor()
    private val writer = Executors.newSingleThreadExecutor()
    @Volatile private var socket: BluetoothSocket? = null

    private val btPermissions: Array<String>
        get() = if (Build.VERSION.SDK_INT >= 31) arrayOf(Manifest.permission.BLUETOOTH_CONNECT) else emptyArray()

    fun register(context: Context, m: BinaryMessenger) {
        app = context
        EventChannel(m, "metta_watch/spp_data").setStreamHandler(data)
        EventChannel(m, "metta_watch/spp_state").setStreamHandler(state)
        MethodChannel(m, "metta_watch/spp").setMethodCallHandler { call, result ->
            when (call.method) {
                "bonded" -> Permissions.request(app, btPermissions) { ok ->
                    if (!ok) result.error("permission", "Falta el permiso de Bluetooth.", null) else result.success(bonded())
                }
                "connect" -> Permissions.request(app, btPermissions) { ok ->
                    if (!ok) return@request result.error("permission", "Falta el permiso de Bluetooth.", null)
                    val id = call.argument<String>("id")!!
                    val uuid = UUID.fromString(call.argument<String>("uuid")!!)
                    io.execute {
                        // Any unexpected error must come back as a message, never close the app.
                        try {
                            connect(id, uuid, result)
                        } catch (e: Throwable) {
                            close()
                            Bridges.main.post {
                                result.error("connect", "Error al abrir el Bluetooth: ${e.message ?: e.javaClass.simpleName}", null)
                            }
                        }
                    }
                }
                "write" -> {
                    val bytes = call.arguments as ByteArray
                    val s = socket ?: return@setMethodCallHandler result.error("closed", "El reloj no está conectado.", null)
                    writer.execute {
                        try {
                            s.outputStream.write(bytes)
                            s.outputStream.flush()
                            Bridges.main.post { result.success(null) }
                        } catch (e: IOException) {
                            close()
                            Bridges.main.post { result.error("io", e.message, null) }
                        }
                    }
                }
                "disconnect" -> {
                    close()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun adapter() = (app.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager).adapter

    @SuppressLint("MissingPermission")
    private fun bonded(): List<Map<String, String>> {
        val a = adapter() ?: return emptyList()
        return a.bondedDevices.map { mapOf("id" to it.address, "name" to (it.name ?: it.address)) }
    }

    @SuppressLint("MissingPermission")
    private fun connect(id: String, uuid: UUID, result: MethodChannel.Result) {
        close()
        val a = adapter()
        if (a == null || !a.isEnabled) {
            Bridges.main.post { result.error("off", "El Bluetooth está apagado.", null) }
            return
        }
        val dev = try {
            a.getRemoteDevice(id)
        } catch (e: IllegalArgumentException) {
            Bridges.main.post { result.error("connect", "La dirección del reloj no es válida ($id).", null) }
            return
        }
        if (dev.bondState != BluetoothDevice.BOND_BONDED) {
            Bridges.main.post {
                result.error(
                    "connect",
                    "El reloj no está emparejado en el Bluetooth del teléfono. Emparéjalo en Ajustes > Bluetooth y vuelve a intentar.",
                    null,
                )
            }
            return
        }
        // Stopping a running scan speeds up the link, but Android 12+ only allows it
        // with the "Nearby devices" scan permission, so skip it when that is missing.
        val canScan = Build.VERSION.SDK_INT < 31 ||
            app.checkSelfPermission(Manifest.permission.BLUETOOTH_SCAN) == PackageManager.PERMISSION_GRANTED
        if (canScan) {
            try {
                if (a.isDiscovering) a.cancelDiscovery()
            } catch (ignored: SecurityException) {
            }
        }
        // Some phones only open the watch's serial port one way, so try the
        // usual secure socket, then the insecure one, then channel 1 directly.
        val ways = listOf<Pair<String, () -> BluetoothSocket>>(
            "seguro" to { dev.createRfcommSocketToServiceRecord(uuid) },
            "inseguro" to { dev.createInsecureRfcommSocketToServiceRecord(uuid) },
            "canal 1" to {
                dev.javaClass.getMethod("createRfcommSocket", Int::class.javaPrimitiveType).invoke(dev, 1) as BluetoothSocket
            },
        )
        val errors = mutableListOf<String>()
        for ((name, make) in ways) {
            var s: BluetoothSocket? = null
            try {
                s = make()
                s.connect()
            } catch (e: Exception) {
                errors.add("$name: ${e.cause?.message ?: e.message ?: e.javaClass.simpleName}")
                try {
                    s?.close()
                } catch (ignored: IOException) {
                }
                Thread.sleep(400)
                continue
            }
            val sock = s ?: continue
            socket = sock
            state.send(true)
            Bridges.main.post { result.success(null) }
            readLoop(sock)
            return
        }
        val kind = when (dev.type) {
            BluetoothDevice.DEVICE_TYPE_CLASSIC -> "clásico"
            BluetoothDevice.DEVICE_TYPE_LE -> "solo LE"
            BluetoothDevice.DEVICE_TYPE_DUAL -> "dual"
            else -> "desconocido"
        }
        val hasSpp = dev.uuids?.any { it.uuid == uuid } ?: false
        val detail = "(tipo $kind, puerto serie ${if (hasSpp) "anunciado" else "no anunciado"}; ${errors.joinToString("; ")})"
        close()
        Bridges.main.post { result.error("connect", detail, null) }
    }

    private fun readLoop(s: BluetoothSocket) {
        val buf = ByteArray(4096)
        try {
            val input = s.inputStream
            while (true) {
                val n = input.read(buf)
                if (n < 0) break
                if (n > 0) data.send(buf.copyOf(n))
            }
        } catch (e: Exception) {
            // Link dropped.
        }
        if (socket === s) close()
    }

    private fun close() {
        val s = socket ?: return
        socket = null
        try {
            s.close()
        } catch (e: IOException) {
        }
        state.send(false)
    }
}

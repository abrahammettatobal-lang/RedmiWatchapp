# Prompt para tu agente (Cursor / Windsurf / Gemini)

Copia todo lo que está debajo de la línea.

---

## Rol
Eres un ingeniero senior de Flutter, Bluetooth y protocolos de wearables. Vas a construir **METTA Watch**, una app propia (Android + Windows) que reemplaza a la app del teléfono para un **Xiaomi Redmi Watch 6**: notificaciones, llamadas, salud, alarmas, clima, música, buscar dispositivo e **instalación de apps de terceros (.rpk) y esferas**.

## Contexto
- El reloj usa el protocolo **Xiaomi protobuf** (Xiaomi Vela / HyperOS). La referencia abierta es **Gadgetbridge** (Codeberg, AGPL-3.0): clases `XiaomiSupport`, `XiaomiAuthService`, `XiaomiBleSupport`, `XiaomiSppSupport`, el archivo `xiaomi.proto` y el servicio de RPK (`RpkService`, PR 5864). Otra referencia para .rpk y esferas es **AstroBox** (Tauri, AGPL-3.0).
- Licencia del proyecto: **[AGPL-3.0 | código propio clean room]** ← elige una antes de empezar.
  - Si es AGPL-3.0, puedes portar código de Gadgetbridge a Dart conservando avisos de copyright.
  - Si es clean room, lee Gadgetbridge solo para entender el protocolo y escribe todo desde cero; no copies archivos ni bloques de código.
- **Prohibido** usar código, recursos o textos de "Notify for Xiaomi" (app comercial).
- El reloj necesita una **auth key** de 32 hex que el usuario saca de Mi Fitness. El reloj solo acepta **una conexión a la vez**.
- No sé con certeza si el Redmi Watch 6 habla por BLE o por SPP: implementa ambos tras la interfaz `WatchTransport` y deja elegir en ajustes, con detección automática como opción.

## Base del proyecto
Ya existe un esqueleto en la carpeta del proyecto (`pubspec.yaml`, `lib/core/transport`, `lib/core/auth`, `lib/core/protocol`, `lib/platform`, `native/android`, `native/windows`, `proto/`). Corre primero `flutter create . --org mx.metta --platforms=android,windows` para generar los runners sin borrar lo existente, y mueve los archivos de `native/` a sus carpetas reales.

## Stack (no lo cambies sin avisar)
- Flutter 3.24+ y Dart 3.5+, Material 3, tema claro/oscuro.
- Estado: Riverpod. Base de datos: drift (SQLite). Llave guardada con flutter_secure_storage.
- BLE: `universal_ble`. SPP: MethodChannel/EventChannel con Kotlin (BluetoothSocket) y C++/WinRT (Rfcomm + StreamSocket).
- Protobuf: paquete `protobuf` + `protoc_plugin`. Cripto: `pointycastle` (HMAC-SHA256, AES-CCM).
- Windows se empaqueta con el paquete `msix`, con capacidades `bluetooth`, `radios` y `userNotificationListener`.

## Arquitectura
```
lib/
  core/transport/   WatchTransport, BleTransport, SppTransport, troceo y reensamblado
  core/auth/        AuthService: handshake, llaves de sesión, cifrar/descifrar
  core/protocol/    WatchClient: secuencias, timeouts, despacho por servicio; gen/ con protobuf
  features/<x>/     un módulo por servicio del reloj, cada uno con su repositorio y su UI
  platform/         NotificationSource, CallSource (Android), MediaSource
  data/             esquema drift: muestras de actividad, sueño, entrenamientos, dispositivos
  ui/               pantallas
```
Reglas: la lógica del protocolo es Dart puro y probada con pruebas unitarias; nada de UI dentro de `core/`. Cada servicio expone un `Stream` de estado.

## Fases (entrega cada fase funcionando antes de seguir)
1. **Conexión y auth**: escaneo con filtro por nombre, elegir transporte, pedir auth key (validar 32 hex, aceptar prefijo 0x), handshake según `XiaomiAuthService`, sesión cifrada, reconexión con espera creciente, botón "soltar reloj". Pruebas unitarias del cifrado con vectores conocidos.
2. **Básico**: info del reloj (modelo, firmware, serie), batería, sincronizar hora y zona, formato 12/24 h, idioma.
3. **Notificaciones**: Android con NotificationListenerService dentro de un foreground service; Windows con UserNotificationListener (pedir acceso, escuchar cambios). Lista de apps con interruptor por app, deduplicado, recorte de texto largo, respuestas rápidas si el reloj las manda.
4. **Llamadas (solo Android)**: entrante con nombre de contacto, contestar, rechazar, silenciar. Permisos READ_PHONE_STATE, ANSWER_PHONE_CALLS, READ_CONTACTS.
5. **Buscar**: hacer sonar el reloj y que el reloj haga sonar el teléfono o la PC.
6. **Alarmas y relojes mundiales**: listar, crear, editar, borrar.
7. **Clima**: Open-Meteo, ubicación manual o del sistema, envío periódico.
8. **Música**: Android con MediaSession/NotificationListener; Windows con GlobalSystemMediaTransportControlsSessionManager. Título, artista, play/pausa, siguiente, anterior, volumen.
9. **Salud**: descargar archivos de actividad del reloj, parsear (pasos, ritmo cardiaco, sueño con etapas, SpO2, estrés, entrenamientos con GPS), guardar en drift, gráficas diarias/semanales con fl_chart, exportar CSV y GPX.
10. **Instalador**: elegir .rpk o esfera con file_picker, revisar compatibilidad, subir por trozos con barra de progreso y reintento, listar apps instaladas y desinstalar. Advertir que un archivo incorrecto puede dejar mal el reloj.
11. **Calendario y contactos**: sincronizar eventos próximos y contactos favoritos.
12. **Ajustes del reloj**: metas, monitoreo de ritmo cardiaco/SpO2/estrés, modo de uso, pantalla siempre encendida, lo que el protocolo permita.
13. **PC**: icono en bandeja, arrancar con Windows, ventana mínima.

## Calidad
- Registros de depuración con opción para exportar el log de paquetes (sin la auth key).
- Manejo de errores visible para el usuario en español.
- Pruebas: unitarias para framing, cifrado y parseo de protobuf; un modo simulador del reloj para probar la UI sin hardware.
- No guardes la auth key en texto plano ni la imprimas en logs.

## Entregables por fase
Código, pruebas pasando, y una nota breve de qué quedó y qué falta. Si algo del protocolo no está claro en Gadgetbridge, dilo y propón cómo verificarlo con el reloj real en vez de inventarlo.

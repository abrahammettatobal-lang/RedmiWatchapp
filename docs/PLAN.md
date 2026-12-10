# METTA Watch: companion propio para Redmi Watch 6 (Windows + Android)

Revisado el 10 de diciembre de 2026.

## ¿Se puede? Sí.
- Gadgetbridge (código abierto, AGPL-3.0) marca el **Redmi Watch 6** como "mostly supported" dentro de su familia **Xiaomi protobuf**: cubre lo esencial del día a día.
- Instalar **apps de terceros (.rpk)** y **esferas** en relojes Xiaomi Vela con protocolo protobuf ya lo hacen herramientas abiertas: **AstroBox** (Tauri, núcleo AGPL-3.0, repo archivado) y Gadgetbridge (servicio RpkService, fusionado en marzo de 2026, probado en Mi Band 9). El proyecto RedmiWatch_PrayerTime instala su .rpk en un Redmi Watch 6 (M2523W1) con AstroBox-NG.

## Requisitos y límites reales
1. **Auth key**: el reloj exige una llave de 32 caracteres hex. Se obtiene emparejando primero con Mi Fitness y sacándola de:
   - los logs de Mi Fitness (`/sdcard/Android/data/com.xiaomi.wearable/files/log/`, buscar `encryptKey`/`authKey`), sin root, por adb o MTP;
   - la base de datos de Mi Fitness (con root);
   - o Xiaomi Cloud Tokens Extractor (proyecto abierto en GitHub).
   No hay que desemparejar en Mi Fitness: eso invalida la llave.
2. **Una sola conexión a la vez**: el reloj se conecta a un solo cliente. Si la PC está conectada, el teléfono no (y al revés). La app debe dejar "soltar" el reloj fácilmente.
3. **Transporte**: la familia Xiaomi protobuf usa BLE o Bluetooth clásico (SPP) según el modelo, y algunos soportan ambos. No pude leer el archivo exacto del Redmi Watch 6 en el código de Gadgetbridge, así que la app trae los dos transportes y hay que confirmar en el reloj cuál funciona.
4. **Lo que Gadgetbridge aún no tiene** (y por tanto tampoco tendrás gratis): algunos ajustes (orden de apps, sensibilidad de levantar muñeca, modo No molestar), presión arterial, respiración en sueño, tiempo de pie (se descarga pero no se muestra), ciclos, ritmo cardiaco en tiempo real para otras apps.
5. **Llamadas**: en Android sí (estado del teléfono, contestar/rechazar). En Windows no hay llamadas que reenviar, salvo integrar algo como Phone Link, que no tiene API pública. Queda fuera en Windows.
6. **Windows y notificaciones**: `UserNotificationListener` funciona en apps empaquetadas (MSIX) con la capacidad `userNotificationListener`. La app de Windows se distribuye como MSIX.
7. **Android en segundo plano**: hace falta un foreground service para mantener la conexión.

## Licencia (decisión tuya)
- **Notify for Xiaomi** es comercial: no se usa nada de su código ni recursos. Del APK solo se tomó la idea de funciones.
- **Gadgetbridge y AstroBox son AGPL-3.0**:
  - Si **copias o traduces su código** (incluido `xiaomi.proto`), tu app debe ser AGPL-3.0 y entregar el código fuente a quien la use. Para uso personal o para publicarla abierta, eso no estorba y te ahorra semanas.
  - Si quieres una app **cerrada o de pago**, solo puedes **aprender** el protocolo leyendo su código y escribir el tuyo desde cero (clean room), sin copiar archivos.
  - Sugerencia: AGPL-3.0, porque el protocolo de cifrado y el parseo de actividad son lo más difícil y así puedes portarlos directamente.

## Stack recomendado: Flutter (Android + Windows)
- Ya lo usas, y un solo código en Dart cubre Android y Windows (protocolo, cifrado, base de datos, UI).
- BLE: `universal_ble` (BSD-3), soporta Android y Windows con escaneo, GATT, notificaciones y emparejamiento. En Windows el MTU lo negocia el sistema.
- SPP y notificaciones del sistema: canales de plataforma pequeños (Kotlin en Android, C++/WinRT en Windows).
- Tauri 2 con Rust quedó atrás porque su soporte BLE en Android (btleplug) es más inmaduro y las piezas nativas de Android serían más trabajo. .NET/C# cubre bien Windows pero no da APK sin un segundo proyecto.

## Funciones en orden de construcción
1. **Conexión y auth**: escaneo, elegir BLE o SPP, guardar auth key cifrada, handshake, sesión cifrada, reconexión.
2. **Lo básico**: info del reloj, batería, sincronizar hora, idioma y formato 12/24 h.
3. **Notificaciones**: Android (NotificationListenerService) y Windows (UserNotificationListener), filtro por app, iconos/nombre de app, respuestas rápidas si el reloj las manda.
4. **Llamadas** (solo Android): entrante, contestar, rechazar, silenciar.
5. **Buscar reloj / buscar teléfono o PC**.
6. **Alarmas y relojes mundiales**.
7. **Clima** (proveedor abierto como Open-Meteo, sin llave).
8. **Música**: Android MediaSession; Windows `GlobalSystemMediaTransportControlsSessionManager`.
9. **Salud**: pasos, ritmo cardiaco, sueño (con etapas), SpO2, estrés, entrenamientos; guardar en SQLite (drift), gráficas, exportar CSV/GPX.
10. **Instalador**: subir .rpk (tus juegos Pixel Arcade incluidos) y esferas, listar apps instaladas y desinstalar.
11. **Calendario y contactos**.
12. **Ajustes del reloj**: metas, monitoreo de salud, modo de uso, pantalla siempre encendida, etc.
13. **Extra de PC**: bandeja del sistema y arranque con Windows.

## Fuentes
- Gadgetbridge, página Xiaomi: https://gadgetbridge.org/gadgets/wearables/xiaomi/
- Gadgetbridge, protocolo Xiaomi protobuf: https://gadgetbridge.org/basics/topics/xiaomi-protobuf/
- Gadgetbridge, cómo sacar la auth key: https://gadgetbridge.org/basics/pairing/huami-xiaomi-server/
- PR RpkService (Gadgetbridge): https://codeberg.org/Freeyourgadget/Gadgetbridge/pulls/5864
- RedmiWatch_PrayerTime (instalación de .rpk en Redmi Watch 6): https://github.com/ashahin1/RedmiWatch_PrayerTime
- AstroBox: https://github.com/AstralSightStudios/AstroBox-Public
- universal_ble: https://pub.dev/packages/universal_ble

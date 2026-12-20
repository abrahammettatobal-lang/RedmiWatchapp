# Zinarix Watch

App libre para usar el **Xiaomi Redmi Watch 6** sin Mi Fitness ni Notify for
Xiaomi. Hecha en Flutter, con el protocolo de los relojes Xiaomi portado de
[Gadgetbridge](https://codeberg.org/Freeyourgadget/Gadgetbridge).

Licencia: **GNU AGPL 3.0 o posterior** (ver `LICENSE` y `NOTICE`).

## Cómo funciona

```
 Redmi Watch 6  ──Bluetooth──  Teléfono (APK)  ──Wi-Fi, cifrado──  PC (Windows)
                                  hace todo                         panel de control
```

- **El teléfono (Android) es la app completa** y el único que habla con el
  reloj. Funciona solo, sin PC y sin Mi Fitness.
- **La PC (Windows) es un panel de control.** No usa Bluetooth: se conecta al
  teléfono por la red local y desde ahí maneja todo lo del reloj (alarmas,
  ajustes, salud, clima, música, instalar apps y carátulas). Ya no se turnan:
  el reloj nunca cambia de dueño.
- La PC además manda al reloj **sus notificaciones de Windows** y puede
  **controlar su música** desde el reloj, siempre a través del teléfono.

## Qué hace

- **Conexión** (teléfono): Bluetooth clásico (SPP/RFCOMM) con la clave de
  autenticación del reloj, protocolo V1 y V2, cifrado AES-CCM/CTR, reconexión
  automática.
- **Llave desde tu cuenta Xiaomi**: entras con tu cuenta (contraseña o QR) y la
  app saca la llave de tu reloj. También se puede pegar a mano.
- **Panel de PC**: emparejamiento con código, conexión cifrada, todo se
  controla desde Windows.
- **Notificaciones** al reloj, filtro por app, respuestas rápidas (Android).
- **Llamadas** (Android): quién llama, contestar, rechazar, silenciar.
- **Claude en el reloj**: preguntas desde la app del reloj; las contesta tu PC
  con Claude Code y tu plan de Claude.
- **Buscar reloj** y **buscar teléfono/PC** desde el reloj.
- **Alarmas** (hasta 10) y **relojes mundiales**.
- **Clima** con Open-Meteo (gratis, sin cuenta).
- **Música**: lo que suena y control desde el reloj (Android y Windows).
- **Salud**: pasos, calorías, ritmo cardiaco, SpO2, estrés, sueño por etapas,
  entrenamientos con GPS; gráficas y exportación a CSV y GPX.
- **Instalador**: apps rápidas de terceros (`.rpk`) y carátulas, lista de lo
  instalado, desinstalar, elegir carátula. Desde la PC también: el archivo
  viaja PC → teléfono → reloj.
- **Agenda** (importando un `.ics`) y **contactos favoritos**.
- **Ajustes del reloj**: 24 h, idioma, monitoreo de ritmo cardiaco, SpO2 y estrés.
- **Funciones nuevas**: ver `docs/FUNCIONES_NUEVAS.md`.
- **Simulador**: un reloj falso para probar la app sin el reloj.

## Antes de empezar: la llave del reloj

El reloj pide una llave de 32 caracteres hexadecimales. Xiaomi la crea cuando
vinculas el reloj por primera vez con Mi Fitness (o Zepp Life) y la guarda en tu
cuenta Xiaomi.

**Cómo sacarla desde la app (en el teléfono):**
1. Empareja el reloj en Bluetooth del teléfono y elígelo en la app.
2. Toca **"Sacar la llave con mi cuenta Xiaomi"**.
3. Entra con tu correo o teléfono y contraseña, o escanea un QR desde la app
   Mi Home o Mi Fitness de otro teléfono. Si Xiaomi lo pide, escribe el texto de
   la imagen o el código que te manda por correo.
4. Elige tu reloj de la lista; la app lo marca si coincide con el que elegiste.

La app busca primero en el servicio de salud de Xiaomi, donde Mi Fitness
guarda los relojes y pulseras, y después en Mi Home. Si no encuentra ningún
reloj, muestra lo que respondió cada servicio (sin llaves ni contraseñas) con
un botón para copiarlo.

La contraseña solo se manda a Xiaomi y nunca se guarda. Lo único que se guarda
es la llave, en el almacén seguro del teléfono, y no aparece en el Registro.

Este método es el que documenta Gadgetbridge (la herramienta "Xiaomi Cloud
Tokens Extractor", reescrita aquí en Dart). Límites:
- El reloj tiene que estar vinculado a tu cuenta al menos una vez. No existe
  un método público para emparejarlo sin ninguna llave.
- **No lo desvincules en Mi Fitness**: eso cambia la llave.
- Si Xiaomi cambia su servicio, esta opción puede dejar de funcionar. La opción
  de pegar la llave a mano sigue ahí.
- Mientras la app del teléfono esté conectada, cierra Mi Fitness: el reloj
  acepta un solo cliente a la vez.

## Conectar la PC al teléfono

1. En el teléfono abre **Panel de PC**, enciende **"Permitir PC en esta red"**
   y toca **"Mostrar un código"**.
2. En la PC abre la app: busca el teléfono en la red (o escribe la IP que
   muestra el teléfono).
3. Escribe el código de 12 caracteres y toca **Emparejar**.

Desde entonces la PC se conecta sola cada vez que el teléfono está en la misma
red. Para quitar una PC: en el teléfono, Panel de PC → PC emparejadas.

**Seguridad:**
- El código sirve una sola vez, dura 5 minutos y se anula tras 5 intentos
  fallidos.
- Teléfono y PC acuerdan llaves con ECDH P-256 y HKDF-SHA256; cada mensaje va
  cifrado con AES-256-GCM. Un mensaje alterado cierra la conexión.
- Al emparejar, el teléfono le da a la PC una llave propia de 256 bits que se
  guarda en el almacén seguro de Windows. Quitar la PC en el teléfono la anula.
- El teléfono solo acepta conexiones de redes privadas (192.168.x, 10.x,
  172.16-31.x y 100.64-127.x de VPN). Usa el puerto TCP 47820 y UDP 47821 para
  que la PC lo encuentre.

**¿Y fuera de casa?** No abras puertos en tu router: dejarías el teléfono
expuesto a internet. Si lo necesitas, instala una VPN como
[Tailscale](https://tailscale.com) en el teléfono y en la PC, y en la PC
escribe la IP de Tailscale del teléfono (empieza con 100.). La búsqueda
automática no funciona por VPN, pero la IP a mano sí. Para el uso normal en casa
no hace falta.

## Compilar

Requisitos: Flutter 3.50 o más nuevo.

```
flutter pub get
flutter test
```

### Actualizaciones automáticas
En cada push a `main`, GitHub publica una versión nueva en Releases
(`zinarix-watch.apk` y el instalador `zinarix-watch-setup.exe`). La app revisa al abrirse
si hay una más nueva y avisa; también se puede buscar en **Ajustes →
Actualizaciones**.
- **Android:** descarga el APK y abre el instalador del sistema, que pide
  confirmar. La primera vez Android pide permitir instalar apps desde Zinarix
  Watch. Para que la versión nueva se instale encima de la anterior, el APK
  tiene que salir firmado siempre con tu misma llave: sigue
  [docs/FIRMA_ANDROID.md](docs/FIRMA_ANDROID.md) una sola vez. La llave ya
  existe desde build-11: las versiones de ahí en adelante se instalan encima.
- **Windows:** descarga el instalador y lo corre sin preguntas: cierra la
  app, instala la versión nueva y la vuelve a abrir. El instalador pone la app
  en tu usuario (`%LOCALAPPDATA%\Programs\Zinarix Watch`), con acceso en el
  menú Inicio y desinstalador en Configuración → Aplicaciones; no pide
  permisos de administrador. Las copias portátiles de build-12 o antes no
  se actualizan solas: descarga el instalador una vez desde Releases.
- Solo acepta archivos de los Releases de este repositorio, y revisa que su
  tamaño y su huella SHA-256 coincidan con lo publicado.

### Sin instalar nada: compilar en GitHub
El proyecto trae `.github/workflows/build.yml`. Sube la carpeta a un repositorio
tuyo en GitHub: en cada push a `main` (o desde la pestaña Actions, botón
"Run workflow") GitHub corre las pruebas y compila el APK de Android y el
instalador de Windows. Al terminar, descárgalos en la página de esa ejecución,
sección Artifacts (`zinarix-watch-android` y `zinarix-watch-windows`), o en Releases.

### macOS
Ver [docs/MAC.md](docs/MAC.md). En CI se compila en `macos-latest` y se
empaqueta como `zinarix-watch-macos.dmg` (macos/packaging/build-dmg.sh).

### Linux
En CI se compila en Ubuntu 22.04 y se empaqueta como `zinarix-watch_amd64.deb`
y `zinarix-watch-x86_64.AppImage` (linux/packaging/build-packages.sh). En Linux
la app es un panel del teléfono por la red local; todavía no se conecta al
reloj por Bluetooth ni lee las notificaciones de Linux.

```
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev libsecret-1-dev
flutter build linux --release
```

Instalar: `sudo apt install ./zinarix-watch_amd64.deb`, o
`chmod +x zinarix-watch-x86_64.AppImage` y abrirla. Guarda la llave en el
llavero del sistema (gnome-keyring o KWallet).

### Windows
Necesitas Windows 10/11 con Visual Studio 2022 (carga "Desarrollo para el
escritorio con C++") y el SDK de Windows 10.0.19041 o más nuevo.

```
flutter build windows --release
```

El ejecutable queda en `build\windows\x64\runner\Release\`.

Notas de Windows:
- La app de Windows no usa Bluetooth; necesita el teléfono emparejado (ver
  arriba). La primera vez, Windows puede preguntar si la app puede usar la red
  privada: acepta para que encuentre el teléfono.
- **Leer las notificaciones de Windows** solo funciona si la app se instala
  como paquete MSIX con la capacidad `userNotificationListener`. Sin MSIX, todo
  lo demás funciona y la pantalla de notificaciones avisa que falta el permiso.
- Windows no permite contestar notificaciones de otras apps ni reenviar
  llamadas.

### Android (APK)
Necesitas el SDK de Android (Android Studio).

```
flutter build apk --release
```

El APK queda en `build/app/outputs/flutter-apk/app-release.apk`. Si defines
`ANDROID_KEYSTORE_FILE`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` y
`ANDROID_KEY_PASSWORD`, se firma con esa llave (ver
[docs/FIRMA_ANDROID.md](docs/FIRMA_ANDROID.md)); si no, con la de depuración.

Al abrirla, la app pide: acceso a notificaciones, Bluetooth cercano, teléfono y
registro de llamadas (para mostrar quién llama). Mientras está conectada
muestra una notificación fija para que Android no la cierre; eso también
mantiene abierto el Panel de PC. Con la pantalla apagada, algunos teléfonos no
responden a la búsqueda automática de la PC; en ese caso escribe la IP a mano.

## Estructura

```
lib/
  core/            protocolo del reloj (portado de Gadgetbridge)
    auth/          clave, autenticación
    protocol/      paquetes V1/V2, cifrado, enlace
    services/      sistema, notificaciones, alarmas, clima, música,
                   agenda, contactos, instalador, salud
    health/        lectura de archivos de actividad
    transport/     Bluetooth clásico y BLE
    cloud/         llave desde la cuenta Xiaomi
  remote/          enlace teléfono-PC: cifrado, emparejamiento, servidor
                   del teléfono (hub_server) y reloj remoto de la PC
                   (remote_watch)
  app/session.dart estado de la conexión y todo lo que corre al conectar
                   (papel de teléfono o de panel)
  features/pc/     funciones nuevas para la computadora
  data/            base de datos (drift), exportación CSV/GPX, lector .ics
  platform/        canales hacia el código nativo
  ui/              pantallas
android/           código nativo Kotlin
windows/runner/    código nativo C++ (watch_channels.cpp)
test/              pruebas (protocolo, servicios, pantallas, .ics, nube,
                   enlace cifrado, teléfono y PC de punta a punta)
tool/              generador de vectores de prueba (Python)
```

## Estado y límites conocidos

- **No se ha probado con un Redmi Watch 6 real.** El protocolo se probó contra
  vectores calculados por separado y un reloj falso en las pruebas; el
  primer uso real puede pedir ajustes. Para reportar un fallo, guarda la
  pantalla **Registro** (no incluye la clave).
- El código nativo de Android y Windows no se pudo compilar en el entorno donde
  se escribió; la primera compilación puede marcar errores menores.
- **La llave desde la cuenta Xiaomi no se ha probado con una cuenta real.** Se
  probó contra respuestas simuladas y valores de referencia de la herramienta
  original. Si falla, el Registro dice en qué paso.
- El panel de PC se probó de punta a punta con el reloj simulado en las
  pruebas, no en una red real.
- Salud: se leen actividad diaria, etapas y detalles de sueño, resumen de
  entrenamiento y GPS. Falta el resumen diario, las mediciones manuales y el
  detalle por segundo de entrenamientos. Calorías, distancia y ritmo medio del
  entrenamiento solo salen para correr/caminar, libre y bici fija. Los archivos
  crudos se guardan para no perder datos.
- Relojes mundiales: Xiaomi usa códigos propios de ciudad y solo se conocen dos
  (Lisboa y Sídney).
- El No molestar automático (función nueva 3) es experimental.

## Créditos

Protocolo, cifrado y lectura de actividad: Gadgetbridge (AGPL-3.0). Detalles en
`NOTICE`.

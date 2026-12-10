# Funciones nuevas

Estas funciones no existen en Notify for Xiaomi ni en Gadgetbridge. Las de la
PC viven en `lib/features/pc/pc_features.dart` y se configuran en la pantalla
**Funciones de PC** de la app de Windows. La PC no habla con el reloj: cada
orden viaja por la red al teléfono, y el teléfono la manda al reloj.

| # | Función | Plataforma | Estado |
|---|---------|-----------|--------|
| 1 | Bloquear la PC al alejarte | Windows | Lista |
| 2 | Recordatorio de descanso | Windows (Linux/macOS sin medir inactividad) | Lista |
| 3 | Concentración de Windows → No molestar del reloj | Windows | Experimental |
| 4 | Modo presentador | Windows | Lista |
| 5 | Carpeta de desarrollo para .rpk | Windows, Linux, macOS | Lista |
| 6 | Portapapeles al reloj | Todas | Lista |
| 7 | Panel de PC: todo el reloj desde Windows | Windows + Android | Lista (sin probar en red real) |
| 8 | Notificaciones de Windows al reloj | Windows + Android | Lista (requiere MSIX) |
| 9 | Música de la PC desde el reloj | Windows + Android | Lista |
| 10 | Llave desde tu cuenta Xiaomi | Android | Lista (sin probar con cuenta real) |

## 1. Bloquear la PC al alejarte
Si el reloj se desconecta del teléfono, o el teléfono sale de la red Wi-Fi (te
fuiste con el teléfono), Windows se bloquea con `LockWorkStation`. No se
bloquea mientras se está conectando ni si tú desconectas a mano.

## 2. Recordatorio de descanso
Cada minuto la app pregunta a Windows cuántos segundos lleva sin teclado ni
ratón (`GetLastInputInfo`). Si llevas 5 minutos sin tocarlos, la cuenta vuelve
a cero. Al llegar al límite que elijas (30, 45, 60 o 90 minutos) el reloj vibra
con un aviso "Hora de un descanso".

## 3. Concentración → No molestar
Cuando Windows está en Asistente de concentración, en modo presentación o con
una app en pantalla completa (`SHQueryUserNotificationState`), la app activa
el No molestar del reloj, y lo apaga cuando termina. El comando de No molestar
del reloj no se ha probado con un Redmi Watch 6 real, por eso está marcado
como experimental.

## 4. Modo presentador
Con el modo activado, los botones de música del reloj controlan diapositivas:
siguiente o subir volumen → flecha derecha, anterior o bajar volumen → flecha
izquierda, pausa/reproducir → tecla B (pantalla en negro en PowerPoint y
Google Slides).

## 5. Carpeta de desarrollo para .rpk
Eliges una carpeta; cada vez que guardas o compilas un `.rpk` ahí, la app
espera 2 segundos, revisa el archivo y lo reinstala en el reloj. Al terminar,
el reloj muestra "App actualizada". Pensado para desarrollar tus propias apps
rápidas (por ejemplo tus juegos) sin tocar el teléfono: el archivo pasa solo
por él.

## 6. Portapapeles al reloj
Un botón manda el texto copiado en la computadora al reloj como notificación
(hasta 500 caracteres). Útil para un código, una dirección o una lista corta.

## 7. Panel de PC
La app de Windows controla todo lo del reloj a través del teléfono: alarmas,
relojes mundiales, ajustes, salud (se descarga del teléfono), clima, agenda,
contactos, respuestas rápidas, instalar y quitar apps y carátulas, y el
Registro del teléfono en vivo. Los ajustes compartidos (qué notificaciones
pasan, clima, respuestas rápidas, contactos) se guardan en el teléfono y se
sincronizan en los dos sentidos. Ver README, "Conectar la PC al teléfono".

## 8. Notificaciones de Windows al reloj
Con el interruptor en Funciones de PC, las notificaciones de Windows llegan al
reloj con "(PC)" al final del nombre de la app, mezcladas con las del
teléfono sin chocar. Necesita la app instalada como MSIX.

## 9. Música de la PC desde el reloj
Con el interruptor encendido (o en Modo presentador), los botones de música
del reloj manejan la PC en lugar del teléfono. Al apagarlo vuelven al
teléfono.

## 10. Llave desde tu cuenta Xiaomi
En la pantalla de conexión del teléfono, "Sacar la llave con mi cuenta Xiaomi"
entra a tu cuenta (contraseña con captcha y código por correo, o QR) y lee la
llave del reloj. La contraseña no se guarda. Ver README.

## Extras de desarrollador
- **Mensaje a una app del reloj** (pantalla Apps y carátulas): manda texto a
  una app rápida que escuche mensajes del teléfono (`interconnect`).
- **Registro** (pantalla Registro): tráfico con el reloj para depurar, sin la
  clave de autenticación.
- **Archivos crudos de salud**: cada archivo de actividad que manda el reloj se
  guarda tal cual en la carpeta de datos de la app (`salud_crudo/`), para poder
  agregar parsers después sin perder datos.

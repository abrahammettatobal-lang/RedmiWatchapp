# Zinarix Watch en la Mac

Cada versión trae `zinarix-watch-macos.dmg`. Funciona igual que en Windows:
como panel del teléfono, o conectada directo al reloj por Bluetooth, sin el
teléfono ("Usar esta PC").

## Instalar

1. Descarga `zinarix-watch-macos.dmg` de la versión más reciente y ábrelo.
2. Arrastra **Zinarix Watch** a **Aplicaciones**.
3. Ábrela desde Aplicaciones. La primera vez macOS dice que no puede
   comprobar al desarrollador, porque la app no pasa por la revisión de Apple:
   - Abre **Ajustes del Sistema → Privacidad y seguridad**, baja hasta el
     aviso de Zinarix Watch y toca el botón para abrirla de todos modos.
   - O en la Terminal: `xattr -dr com.apple.quarantine "/Applications/Zinarix Watch.app"`

## Pasar las notificaciones de la Mac al reloj

macOS no deja que una app lea las notificaciones de otras. Zinarix Watch las
lee del Centro de notificaciones, y para eso necesita **Acceso total al disco**:

1. **Ajustes del Sistema → Privacidad y seguridad → Acceso total al disco**.
2. Toca **+**, elige **Zinarix Watch** en Aplicaciones y préndelo.
3. Cierra y vuelve a abrir la app.

En la app, **Notificaciones → Enviar las notificaciones de esta PC** las
manda al reloj. Como en Windows, no se pueden contestar desde el reloj.

La app se firma siempre con el mismo certificado (el de Windows, ver
[FIRMA_WINDOWS.md](FIRMA_WINDOWS.md)), así que macOS guarda este permiso
entre versiones.

## Conectar el reloj directo a la Mac

1. Si el reloj está conectado a la app del teléfono, desconéctalo ahí.
2. Empareja el reloj en **Ajustes del Sistema → Bluetooth**.
3. En Zinarix Watch toca **Usar esta PC**, elige el reloj y saca la llave con
   tu cuenta de Xiaomi.

## Lo que no hay en la Mac

- La música del reloj: macOS no tiene una forma pública de leer ni controlar
  lo que suena.
- Actualizarse sola: por ahora hay que bajar el `.dmg` nuevo y reemplazar la
  app en Aplicaciones.
- El modo No molestar no se puede leer.

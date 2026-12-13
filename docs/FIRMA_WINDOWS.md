# Instalar en Windows con el paquete MSIX

Cada versión trae dos formas de instalar en Windows:

- `zinarix-watch-setup.exe`: el instalador de siempre. No pide nada más.
- `zinarix-watch.msix`: el paquete de Windows. Se instala con doble clic, se
  quita desde Configuración → Aplicaciones como cualquier app de la tienda y
  se actualiza sola desde la app.

Windows solo instala un MSIX firmado por alguien en quien confía. Zinarix
Watch se firma con un certificado propio, así que hay que crear ese
certificado una vez en GitHub y confiar en él una vez en cada computadora.

## 1. Crear el certificado (una sola vez)

1. Si ya no tienes el secreto `SECRETS_TOKEN`, vuelve a crearlo como dicen los
   pasos 1 y 2 de [FIRMA_ANDROID.md](FIRMA_ANDROID.md).
2. **Actions → Crear llave de firma → Run workflow**.

La acción crea el certificado `CN=Zinarix Watch` con una contraseña al azar y
lo guarda en los secretos `WINDOWS_CERT_PFX_BASE64` y `WINDOWS_CERT_PASSWORD`.
La llave de Android que ya existe no se toca. Nunca aparece en el código ni en
los registros.

Después puedes volver a borrar `SECRETS_TOKEN`.

Desde el siguiente push, cada versión trae `zinarix-watch.msix` firmado y
`zinarix-watch.cer`, la parte pública del certificado.

## 2. Confiar en el certificado (una vez por computadora)

1. Descarga `zinarix-watch.cer` de la versión más reciente.
2. Doble clic → **Instalar certificado** → **Equipo local** (pide permiso de
   administrador).
3. Elige **Colocar todos los certificados en el siguiente almacén** →
   **Examinar** → **Personas de confianza** → Aceptar → Siguiente → Finalizar.

O en PowerShell como administrador, en la carpeta de la descarga:

```powershell
Import-Certificate -FilePath .\zinarix-watch.cer -CertStoreLocation Cert:\LocalMachine\TrustedPeople
```

## 3. Instalar

Doble clic en `zinarix-watch.msix` → **Instalar**.

Las versiones nuevas llegan solas: la app baja el `.msix` nuevo, se cierra, se
instala encima y se vuelve a abrir. Mientras el certificado sea el mismo no
hay que volver a confiar en él, así que no lo borres de los secretos.

Si usas el MSIX, desinstala antes la versión del instalador `.exe` para no
tener la app dos veces.

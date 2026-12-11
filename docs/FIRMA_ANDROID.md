# Firma del APK (para que las actualizaciones se instalen solas)

Android solo instala una versión nueva encima de la anterior si las dos están
firmadas con la **misma llave**. Sin llave propia, GitHub firma cada
compilación con una llave distinta y hay que desinstalar antes de actualizar.

La llave se crea una sola vez **dentro de GitHub Actions** y se guarda en los
secretos del repositorio. Nunca aparece en el código, en un `.env` ni en los
registros, y nadie puede leerla (ni tú): GitHub solo la usa al compilar.

## 1. Crear un token que pueda guardar secretos

1. Abre <https://github.com/settings/personal-access-tokens/new>
   (Settings → Developer settings → Fine-grained tokens → Generate new token).
2. **Repository access**: Only select repositories → `RedmiWatchapp`.
3. **Permissions → Repository permissions → Secrets**: Read and write.
4. Genera el token y cópialo.

## 2. Guardar el token en el repositorio

En el repositorio: **Settings → Secrets and variables → Actions → New
repository secret**.

- Nombre: `SECRETS_TOKEN`
- Valor: el token del paso 1

## 3. Correr la acción una vez

**Actions → Crear llave de firma → Run workflow**.

Crea la llave con contraseñas al azar y guarda estos secretos:
`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` y
`ANDROID_KEY_PASSWORD`. Si la llave ya existe, se detiene sin tocar nada.

Después puedes borrar el secreto `SECRETS_TOKEN` y el token en GitHub; ya no
se necesitan.

## 4. Listo

El siguiente push a `main` sale firmado con tu llave. Esa primera vez
desinstala la versión anterior e instala la nueva; de ahí en adelante la app
se actualiza sola desde Ajustes → Actualizaciones.

**No borres los secretos `ANDROID_…`.** GitHub no deja descargarlos, así que si
se borran habría que crear otra llave y desinstalar la app una vez más.

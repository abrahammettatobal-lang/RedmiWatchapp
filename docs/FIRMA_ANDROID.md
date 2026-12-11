# Firma del APK (para que las actualizaciones se instalen solas)

Android solo instala una versión nueva encima de la anterior si las dos están
firmadas con la **misma llave**. Si GitHub firma cada compilación con una llave
distinta, Android dice "La app no está instalada" al actualizar.

Por eso el workflow usa tu propia llave, guardada como secreto del
repositorio. La llave y su contraseña solo las tienes tú y GitHub; nunca se
suben al código.

## 1. Crear la llave (una sola vez)

En tu PC, con Java instalado (viene con Android Studio):

```
keytool -genkeypair -keystore zinarix-watch.jks -storetype PKCS12 -alias zinarix -keyalg RSA -keysize 4096 -validity 36500 -dname "CN=Zinarix Watch, O=Zinarix, C=MX"
```

Te pide una contraseña. Guárdala junto con el archivo `zinarix-watch.jks` en
un lugar seguro: si los pierdes, la siguiente versión ya no se podrá instalar
encima y tendrás que desinstalar la app una vez.

## 2. Pasar la llave a texto

En PowerShell:

```
[Convert]::ToBase64String([IO.File]::ReadAllBytes("zinarix-watch.jks")) | Set-Clipboard
```

Eso copia la llave como texto al portapapeles.

## 3. Guardarla en GitHub

En el repositorio: **Settings → Secrets and variables → Actions → New
repository secret**. Crea estos cuatro:

| Nombre | Valor |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | el texto que copiaste en el paso 2 |
| `ANDROID_KEYSTORE_PASSWORD` | la contraseña del paso 1 |
| `ANDROID_KEY_ALIAS` | `zinarix` |
| `ANDROID_KEY_PASSWORD` | la misma contraseña del paso 1 |

## 4. Listo

El siguiente push a `main` ya sale firmado con tu llave. La primera vez
desinstala la versión anterior e instala esa; de ahí en adelante la app se
actualiza sola desde Ajustes → Actualizaciones.

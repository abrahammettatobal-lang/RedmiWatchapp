#!/bin/bash
# SPDX-License-Identifier: AGPL-3.0-or-later
#
# Signs build/macos/Build/Products/Release/Zinarix Watch.app and packs it into
# build/dmg/zinarix-watch-macos.dmg. Used by CI.
#
# It signs with the same certificate as the Windows MSIX (CN=Zinarix Watch,
# secrets WINDOWS_CERT_PFX_BASE64 and WINDOWS_CERT_PASSWORD). A signature that
# stays the same from one version to the next lets macOS keep the permissions
# (Full Disk Access for the notifications, Bluetooth) after an update. Without
# the certificate the app is signed ad hoc, and macOS asks for those
# permissions again after every update.
set -euo pipefail
app="build/macos/Build/Products/Release/Zinarix Watch.app"
ent="macos/Runner/Release.entitlements"
out="build/dmg"
[ -d "$app" ] || { echo "::error::No encontré $app"; exit 1; }
rm -rf "$out" && mkdir -p "$out"

identity="-"

# Puts the certificate in a temporary keychain and sets $identity.
import_cert() {
  local work ossl kc kcpass
  work=$(mktemp -d)
  ossl="$(brew --prefix openssl@3 2>/dev/null)/bin/openssl"
  [ -x "$ossl" ] || ossl=openssl
  printf '%s' "$WINDOWS_CERT_PFX_BASE64" | base64 --decode > "$work/in.p12" || return 1
  # macOS's keychain can't read the AES-protected .pfx; repack it the old way.
  "$ossl" pkcs12 -in "$work/in.p12" -passin env:WINDOWS_CERT_PASSWORD -nodes -out "$work/all.pem" >/dev/null 2>&1 || return 1
  "$ossl" pkcs12 -export -in "$work/all.pem" -out "$work/mac.p12" -passout env:WINDOWS_CERT_PASSWORD \
    -keypbe PBE-SHA1-3DES -certpbe PBE-SHA1-3DES -macalg sha1 >/dev/null 2>&1 || return 1
  "$ossl" x509 -in "$work/all.pem" -outform der -out "$work/cert.cer" >/dev/null 2>&1 || return 1
  rm -f "$work/in.p12" "$work/all.pem"
  kc="$work/sign.keychain-db"
  kcpass=$(openssl rand -hex 16)
  security create-keychain -p "$kcpass" "$kc" || return 1
  security set-keychain-settings -lut 3600 "$kc"
  security unlock-keychain -p "$kcpass" "$kc" || return 1
  security import "$work/mac.p12" -k "$kc" -P "$WINDOWS_CERT_PASSWORD" -T /usr/bin/codesign >/dev/null || return 1
  rm -f "$work/mac.p12"
  security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$kcpass" "$kc" >/dev/null || return 1
  # shellcheck disable=SC2046
  security list-keychains -d user -s "$kc" $(security list-keychains -d user | tr -d '"')
  # codesign wants a certificate it trusts for code signing.
  sudo security add-trusted-cert -d -r trustAsRoot -p codeSign -k /Library/Keychains/System.keychain "$work/cert.cer" \
    || echo "::warning::No pude marcar el certificado como confiable en el runner."
  identity=$(shasum -a 1 "$work/cert.cer" | cut -d' ' -f1 | tr 'a-f' 'A-F')
}

if [ -n "${WINDOWS_CERT_PFX_BASE64:-}" ] && [ -n "${WINDOWS_CERT_PASSWORD:-}" ]; then
  umask 077
  if ! import_cert; then
    echo "::warning::No pude preparar el certificado de Zinarix Watch."
    identity="-"
  fi
  umask 022
fi

sign() {
  # Frameworks inside first, then the app itself with its entitlements.
  codesign --force --deep --timestamp=none --sign "$1" "$app" &&
    codesign --force --timestamp=none --entitlements "$ent" --sign "$1" "$app"
}
if ! sign "$identity"; then
  echo "::warning::No pude firmar con el certificado de Zinarix Watch; la firmo ad hoc."
  identity="-"
  sign "-"
fi
if [ "$identity" = "-" ]; then
  echo "::warning::App de Mac firmada ad hoc: macOS volverá a pedir los permisos después de cada actualización."
fi
codesign --verify --deep --strict "$app"
codesign -d -r- "$app" 2>&1 | grep -i designated || true

stage="$out/stage"
mkdir -p "$stage"
cp -R "$app" "$stage/"
ln -s /Applications "$stage/Aplicaciones"
hdiutil create -volname "Zinarix Watch" -srcfolder "$stage" -ov -format UDZO "$out/zinarix-watch-macos.dmg" >/dev/null
rm -rf "$stage"
echo "DMG listo: $out/zinarix-watch-macos.dmg"

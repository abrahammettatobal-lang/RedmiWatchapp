#!/usr/bin/env bash
# Packs the Linux build (build/linux/x64/release/bundle) as a .deb and an
# AppImage in build/pkg. Usage: build-packages.sh <version>
set -euo pipefail

VERSION="${1:?version}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BUNDLE="$ROOT/build/linux/x64/release/bundle"
OUT="$ROOT/build/pkg"
DESKTOP="$ROOT/linux/packaging/zinarix-watch.desktop"
ICON="$ROOT/assets/brand/zinarix_mark.png"
WORK="$(mktemp -d)"
trap 'rm -rf -- "$WORK"' EXIT

[ -x "$BUNDLE/zinarix-watch" ] || { echo "No encuentro $BUNDLE/zinarix-watch"; exit 1; }
mkdir -p "$OUT"

# ---- .deb: the app in /opt, a command in /usr/bin and a menu entry.
DEB="$WORK/deb"
mkdir -p "$DEB/DEBIAN" "$DEB/opt/zinarix-watch" "$DEB/usr/bin" \
  "$DEB/usr/share/applications" "$DEB/usr/share/icons/hicolor/512x512/apps"
cp -a "$BUNDLE/." "$DEB/opt/zinarix-watch/"
ln -s /opt/zinarix-watch/zinarix-watch "$DEB/usr/bin/zinarix-watch"
cp "$DESKTOP" "$DEB/usr/share/applications/zinarix-watch.desktop"
cp "$ICON" "$DEB/usr/share/icons/hicolor/512x512/apps/zinarix-watch.png"
SIZE=$(du -sk "$DEB/opt" | cut -f1)
cat > "$DEB/DEBIAN/control" <<CONTROL
Package: zinarix-watch
Version: $VERSION
Section: utils
Priority: optional
Architecture: amd64
Installed-Size: $SIZE
Depends: libgtk-3-0, libsecret-1-0
Maintainer: Zinarix <noreply@zinarix.dev>
Homepage: https://github.com/abrahammettatobal-lang/RedmiWatchapp
Description: Zinarix Watch, tu Redmi Watch desde la computadora
 Panel de Zinarix Watch: se conecta al teléfono por la red local para ver
 la salud, los avisos y los ajustes del reloj.
CONTROL
dpkg-deb --root-owner-group --build "$DEB" "$OUT/zinarix-watch_${VERSION}_amd64.deb"

# ---- AppImage: the same bundle with an AppRun that starts it.
APP="$WORK/Zinarix_Watch.AppDir"
mkdir -p "$APP/usr/lib/zinarix-watch"
cp -a "$BUNDLE/." "$APP/usr/lib/zinarix-watch/"
cp "$DESKTOP" "$APP/zinarix-watch.desktop"
cp "$ICON" "$APP/zinarix-watch.png"
cat > "$APP/AppRun" <<'APPRUN'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
exec "$HERE/usr/lib/zinarix-watch/zinarix-watch" "$@"
APPRUN
chmod +x "$APP/AppRun"
TOOL="${APPIMAGETOOL:-appimagetool}"
ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 "$TOOL" "$APP" "$OUT/zinarix-watch-x86_64.AppImage"
ls -l "$OUT"

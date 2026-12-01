#!/bin/sh
# Builds FreeSpeech-<version>-x86_64.AppImage from the tar.gz (run on Linux, with FUSE or APPIMAGE_EXTRACT_AND_RUN=1).
# Usage: sh build-appimage.sh freespeech-desktop-<version>-linux-x64.tar.gz   (appends the AppImage to SHA256SUMS)
set -eu
tarball="$1"
version="$(echo "$tarball" | sed 's/.*desktop-\(.*\)-linux-x64.*/\1/')"
work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT
mkdir -p "$work/AppDir/usr/bin"
tar -xzf "$tarball" -C "$work/AppDir/usr/bin" --strip-components=1
cp "$work/AppDir/usr/bin/freespeech.png" "$work/AppDir/freespeech.png"
sed 's|^Exec=.*|Exec=FreeSpeech|' "$work/AppDir/usr/bin/freespeech.desktop" > "$work/AppDir/freespeech.desktop"
printf '#!/bin/sh\nexec "$(dirname "$(readlink -f "$0")")/usr/bin/FreeSpeech" "$@"\n' > "$work/AppDir/AppRun"
chmod +x "$work/AppDir/AppRun" "$work/AppDir/usr/bin/FreeSpeech"
if [ ! -x appimagetool ]; then
	curl -fsSL -o appimagetool https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage
	chmod +x appimagetool
fi
ARCH=x86_64 ./appimagetool "$work/AppDir" "FreeSpeech-$version-x86_64.AppImage"
sha256sum "FreeSpeech-$version-x86_64.AppImage" >> SHA256SUMS

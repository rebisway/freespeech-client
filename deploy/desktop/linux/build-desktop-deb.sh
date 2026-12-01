#!/bin/sh
# Publishes the desktop client and makes its Linux packages, run on the OLDEST system they must work on
# (Ubuntu 24.04 or Linux Mint 22): a program compiled on a newer system does not run on an older one.
#
#   sh deploy/desktop/linux/build-desktop-deb.sh          (from anywhere in the repository)
#
# Result in out/desktop/release/linux/: freespeech-desktop-<version>-linux-x64.tar.gz,
# freespeech-desktop_<version>_amd64.deb, install.sh, build-appimage.sh, SHA256SUMS. Same layout as
# scripts\build-desktop-linux.ps1 (built from Windows); either one may be used to produce these packages.
set -e

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../.." && pwd)   # the folder with version.props
publish="$root/out/desktop/publish/linux"
out="$root/out/desktop/release/linux"
icon="$root/freespeech.mobile/Resources/AppIcon/appicon.png"

if ! command -v apt-get >/dev/null 2>&1; then
	echo "This script is for Debian, Ubuntu and their derivatives (apt)." >&2
	exit 1
fi

version=$(grep -o '<FsDesktopVersion>[^<]*' "$root/version.props" | head -n 1 | sed 's/.*>//')
[ -n "$version" ] || { echo "FsDesktopVersion not found in version.props." >&2; exit 1; }

echo "== Packages of the build (sudo asks for the password)"
sudo apt-get update
sudo apt-get install -y dpkg-dev

if ! command -v dotnet >/dev/null 2>&1; then
	echo "The .NET SDK is needed (dotnet not found): https://learn.microsoft.com/dotnet/core/install/linux" >&2
	exit 1
fi

echo "== System: $(. /etc/os-release && echo "$PRETTY_NAME"), $(dotnet --version)"

echo "== Build (version $version)"
rm -rf "$publish"
dotnet publish "$root/freespeech.desktop/FreeSpeech.Desktop.csproj" -c Release -r linux-x64 --self-contained true "-p:Version=$version" -p:DebugType=none -o "$publish"

echo "== Package"
rm -rf "$out"
mkdir -p "$out"

desktop_entry() {
	printf '[Desktop Entry]\nType=Application\nName=FreeSpeech\nComment=Encrypted messaging\nExec=%s\nIcon=freespeech\nTerminal=false\nCategories=Network;InstantMessaging;Chat;\nStartupWMClass=FreeSpeech\n' "$1"
}

# 1. tar.gz: freespeech/ (the program, the icon, the shortcut model); install.sh is hosted next to it.
stage_tgz=$(mktemp -d)
cp -a "$publish" "$stage_tgz/freespeech"
chmod +x "$stage_tgz/freespeech/FreeSpeech"
cp "$icon" "$stage_tgz/freespeech/freespeech.png"
desktop_entry freespeech > "$stage_tgz/freespeech/freespeech.desktop"
tar -C "$stage_tgz" --owner=0 --group=0 -czf "$out/freespeech-desktop-${version}-linux-x64.tar.gz" freespeech
rm -rf "$stage_tgz"

# 2. .deb: /opt/freespeech, /usr/bin/freespeech (link), menu shortcut, icon.
stage_deb=$(mktemp -d)
mkdir -p "$stage_deb/DEBIAN" "$stage_deb/opt/freespeech" "$stage_deb/usr/bin" "$stage_deb/usr/share/applications" "$stage_deb/usr/share/icons/hicolor/1024x1024/apps"
cp -a "$publish"/. "$stage_deb/opt/freespeech/"
chmod +x "$stage_deb/opt/freespeech/FreeSpeech"
ln -s /opt/freespeech/FreeSpeech "$stage_deb/usr/bin/freespeech"
cp "$icon" "$stage_deb/usr/share/icons/hicolor/1024x1024/apps/freespeech.png"
desktop_entry /opt/freespeech/FreeSpeech > "$stage_deb/usr/share/applications/freespeech.desktop"

size=$(du -sk "$stage_deb/opt/freespeech" | cut -f1)
cat > "$stage_deb/DEBIAN/control" <<EOF
Package: freespeech
Version: $version
Section: net
Priority: optional
Architecture: amd64
Installed-Size: $size
Depends: libc6, libstdc++6, zlib1g, libfontconfig1, libx11-6, libice6, libsm6, libicu74 | libicu72 | libicu70 | libicu67 | libicu66
Maintainer: Thomas Gourgnier <noreply@freespeech.invalid>
Description: FreeSpeech desktop client
 End-to-end encrypted messaging, groups and files.
EOF
cat > "$stage_deb/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database -q /usr/share/applications || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q /usr/share/icons/hicolor || true
exit 0
EOF
cp "$stage_deb/DEBIAN/postinst" "$stage_deb/DEBIAN/postrm"
chmod 755 "$stage_deb/DEBIAN/postinst" "$stage_deb/DEBIAN/postrm"

dpkg-deb --build --root-owner-group "$stage_deb" "$out/freespeech-desktop_${version}_amd64.deb"
rm -rf "$stage_deb"

cp "$root/deploy/desktop/linux/install.sh" "$root/deploy/desktop/linux/build-appimage.sh" "$out/"

echo "== Checksums"
(cd "$out" && sha256sum ./*.tar.gz ./*.deb > SHA256SUMS)

deb=$(ls "$out"/freespeech-desktop_*.deb)
echo
echo "== Result: $deb"
dpkg -I "$deb" | grep -E 'Version|Depends'
echo
echo "Install it with: sudo apt install $deb"

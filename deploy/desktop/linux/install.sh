#!/bin/sh
# Installs the FreeSpeech desktop client for the current user (no root): program in ~/.local/share/freespeech, command `freespeech`,
# menu shortcut.   Usage:  sh install.sh [base-url]     (default: BASE below, the folder that hosts the .tar.gz and SHA256SUMS)
#                          curl -fsSL <base-url>/install.sh | sh
# Uninstall:  sh install.sh --uninstall   (messages and keys, in the user's configuration folder, are kept)
set -eu
BASE="${1:-https://example.org/freespeech}"
APP="$HOME/.local/share/freespeech"
if [ "${1:-}" = "--uninstall" ]; then
	rm -rf "$APP" "$HOME/.local/bin/freespeech" "$HOME/.local/share/applications/freespeech.desktop" "$HOME/.config/autostart/freespeech.desktop"
	echo "FreeSpeech removed."; exit 0
fi
[ "$(uname -m)" = "x86_64" ] || { echo "x86_64 only." >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fetch() { if command -v curl >/dev/null; then curl -fsSL "$1" -o "$2"; else wget -q "$1" -O "$2"; fi; }
fetch "$BASE/SHA256SUMS" "$tmp/SHA256SUMS"
name="$(grep -o 'freespeech-desktop-[^ ]*-linux-x64.tar.gz' "$tmp/SHA256SUMS" | tail -1)"
[ -n "$name" ] || { echo "No package found in $BASE." >&2; exit 1; }
fetch "$BASE/$name" "$tmp/$name"
(cd "$tmp" && grep " $name\$" SHA256SUMS | sha256sum -c -) || { echo "Checksum mismatch: nothing installed." >&2; exit 1; }
rm -rf "$APP.new"; mkdir -p "$APP.new"
tar -xzf "$tmp/$name" -C "$APP.new" --strip-components=1
chmod +x "$APP.new/FreeSpeech"
rm -rf "$APP"; mv "$APP.new" "$APP"
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/1024x1024/apps"
ln -sf "$APP/FreeSpeech" "$HOME/.local/bin/freespeech"
cp "$APP/freespeech.png" "$HOME/.local/share/icons/hicolor/1024x1024/apps/freespeech.png"
sed "s|^Exec=.*|Exec=$APP/FreeSpeech|" "$APP/freespeech.desktop" > "$HOME/.local/share/applications/freespeech.desktop"
if command -v update-desktop-database >/dev/null; then update-desktop-database -q "$HOME/.local/share/applications" || true; fi
echo "FreeSpeech installed: find it in the applications menu, or run: freespeech"

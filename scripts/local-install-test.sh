#!/bin/sh
set -e

echo "[INFO] Local test install to ~/.local (no sudo)"

APP_DIR="$HOME/.local/share/soundcloud-downloader"
BIN_DIR="$HOME/.local/bin"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_BASE="$HOME/.local/share/icons/hicolor"

mkdir -p "$APP_DIR" "$BIN_DIR" "$DESKTOP_DIR" "$ICON_BASE/scalable/apps" "$ICON_BASE/256x256/apps"

# Copy app
cp "$(dirname "$0")/../soundcloud_downloader.py" "$APP_DIR/soundcloud_downloader.py"
chmod +x "$APP_DIR/soundcloud_downloader.py"

# Launcher
cat > "$BIN_DIR/soundcloud-downloader" << 'EOF'
#!/bin/sh
exec python3 "$HOME/.local/share/soundcloud-downloader/soundcloud_downloader.py" "$@"
EOF
chmod +x "$BIN_DIR/soundcloud-downloader"

# Icon
ICON_SRC="$(dirname "$0")/../assets/icon.svg"
if [ -f "$ICON_SRC" ]; then
  cp "$ICON_SRC" "$ICON_BASE/scalable/apps/soundcloud-downloader.svg" 2>/dev/null || true
fi

# Desktop entry
cat > "$DESKTOP_DIR/soundcloud-downloader.desktop" << 'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=SoundCloud Downloader
Comment=Download music from SoundCloud using yt-dlp
Exec=soundcloud-downloader
Icon=soundcloud-downloader
Terminal=false
Categories=AudioVideo;Audio;
Keywords=soundcloud;download;music;audio;yt-dlp;
StartupNotify=true
EOF
chmod +x "$DESKTOP_DIR/soundcloud-downloader.desktop"

# Refresh caches (best-effort)
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache "$ICON_BASE" 2>/dev/null || true
fi

case ":$PATH:" in
  *":$HOME/.local/bin:"*) : ;;
  *) echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc" ;;
esac

echo "[OK] Installed:"
echo "  - $APP_DIR/soundcloud_downloader.py"
echo "  - $BIN_DIR/soundcloud-downloader"
echo "  - $DESKTOP_DIR/soundcloud-downloader.desktop"
echo "  - $ICON_BASE/scalable/apps/soundcloud-downloader.svg"
echo "Try launching from app menu or run: soundcloud-downloader"

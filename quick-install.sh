#!/bin/bash
# One-line installer for SoundCloud Music Downloader
# Usage: curl -fsSL https://raw.githubusercontent.com/reza-ygb/music-downloader/main/quick-install.sh | bash

set -e

echo "🎵 SoundCloud Music Downloader - Quick Installer"
echo "================================================"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }

# Detect distribution
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
elif command -v pacman &> /dev/null; then
    DISTRO="arch"
elif command -v apt &> /dev/null; then
    DISTRO="ubuntu"
elif command -v dnf &> /dev/null; then
    DISTRO="fedora"
else
    print_error "Cannot detect Linux distribution"
    exit 1
fi

print_info "Detected: $DISTRO"

# Install dependencies
print_info "Installing dependencies..."
case $DISTRO in
    ubuntu|debian)
        sudo apt update -qq
        sudo apt install -y python3 python3-tk yt-dlp git wget curl
        ;;
    arch|manjaro|echo)
        sudo pacman -S --needed --noconfirm python python-tkinter tk yt-dlp git wget curl || 
        sudo pacman -S --needed --noconfirm python tk yt-dlp git wget curl
        ;;
    fedora)
        sudo dnf install -y python3 python3-tkinter yt-dlp git wget curl
        ;;
    *)
        print_warning "Unsupported distribution ($DISTRO)"
        print_info "Trying to install yt-dlp via system package manager..."
        
        # Try different package managers
        if command -v pacman &> /dev/null; then
            print_info "Using pacman..."
            sudo pacman -S --needed --noconfirm python tk yt-dlp git wget curl
        elif command -v apt &> /dev/null; then
            print_info "Using apt..."
            sudo apt update -qq
            sudo apt install -y python3 python3-tk yt-dlp git wget curl
        elif command -v dnf &> /dev/null; then
            print_info "Using dnf..."
            sudo dnf install -y python3 python3-tkinter yt-dlp git wget curl
        else
            print_error "No supported package manager found"
            print_info "Please install manually:"
            print_info "- Python 3 with tkinter"
            print_info "- yt-dlp"
            print_info "- git, wget, curl"
            exit 1
        fi
        ;;
esac

# Download and install
INSTALL_DIR="$HOME/.local/share/soundcloud-downloader"
print_info "Installing to $INSTALL_DIR"

# Create directories
mkdir -p "$INSTALL_DIR"
mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/.local/share/applications"

# Download main script
print_info "Downloading application..."
if [ -f "$(dirname "$0")/soundcloud_downloader.py" ]; then
    # Local installation
    cp "$(dirname "$0")/soundcloud_downloader.py" "$INSTALL_DIR/soundcloud_downloader.py"
else
    # Remote installation
    wget -q "https://raw.githubusercontent.com/reza-ygb/music-downloader/main/soundcloud_downloader.py" -O "$INSTALL_DIR/soundcloud_downloader.py"
fi
chmod +x "$INSTALL_DIR/soundcloud_downloader.py"

# Create launcher
cat > "$HOME/.local/bin/soundcloud-downloader" << 'EOF'
#!/bin/bash
cd "$HOME/.local/share/soundcloud-downloader"
python3 soundcloud_downloader.py "$@"
EOF
chmod +x "$HOME/.local/bin/soundcloud-downloader"

# Install icon
ICON_DIR="$HOME/.local/share/icons/hicolor"
mkdir -p "$ICON_DIR/scalable/apps" "$ICON_DIR/256x256/apps"
if [ -f "$(dirname "$0")/assets/icon.svg" ]; then
    cp "$(dirname "$0")/assets/icon.svg" "$ICON_DIR/scalable/apps/soundcloud-downloader.svg" 2>/dev/null || true
elif command -v wget >/dev/null 2>&1; then
    wget -q "https://raw.githubusercontent.com/reza-ygb/music-downloader/main/assets/icon.svg" -O "$ICON_DIR/scalable/apps/soundcloud-downloader.svg" || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache "$ICON_DIR" >/dev/null 2>&1 || true
fi

# Create desktop entry
cat > "$HOME/.local/share/applications/soundcloud-downloader.desktop" << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=SoundCloud Downloader
Name[fa]=دانلودر ساندکلود
Comment=Download music from SoundCloud using yt-dlp
Comment[fa]=دانلود موزیک از ساندکلود
Exec=$HOME/.local/bin/soundcloud-downloader
Icon=soundcloud-downloader
Terminal=false
Categories=AudioVideo;Audio;
Keywords=soundcloud;download;music;audio;yt-dlp;
StartupNotify=true
EOF
chmod +x "$HOME/.local/share/applications/soundcloud-downloader.desktop"

# Update desktop database
if command -v update-desktop-database &> /dev/null; then
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

# Add to PATH
case ":$PATH:" in
    *":$HOME/.local/bin:"*) : ;;
    *)
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
        { echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null; } || true
    ;;
esac

print_success "Installation completed!"
echo
echo "🚀 You can now:"
echo "   • Find 'SoundCloud Downloader' in your applications menu"
echo "   • Run: soundcloud-downloader"
echo "   • Restart terminal or run: source ~/.bashrc"
echo
print_info "Enjoy downloading your favorite music! 🎵"

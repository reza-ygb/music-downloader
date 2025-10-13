#!/bin/bash

# SoundCloud Downloader Installation Script
# Works on Ubuntu, Arch Linux, and Fedora

echo "🎵 SoundCloud Downloader Installation Script"
echo "============================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Detect Linux distribution
detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO=$ID
    else
        print_error "Cannot detect Linux distribution"
        exit 1
    fi
    print_status "Detected distribution: $DISTRO"
}

# Install dependencies based on distribution
install_dependencies() {
    print_status "Installing dependencies..."
    
    case $DISTRO in
        ubuntu|debian)
            print_status "Installing on Ubuntu/Debian..."
            sudo apt update
            sudo apt install -y python3 python3-tk yt-dlp
            ;;
        arch|manjaro)
            print_status "Installing on Arch Linux..."
            sudo pacman -S --needed python python-tkinter yt-dlp
            ;;
        fedora)
            print_status "Installing on Fedora..."
            sudo dnf install -y python3 python3-tkinter yt-dlp
            ;;
        *)
            print_warning "Unsupported distribution. Trying to install with pip..."
            if command -v pip3 &> /dev/null; then
                pip3 install --user yt-dlp
            else
                print_error "Please install yt-dlp manually"
                exit 1
            fi
            ;;
    esac
}

# Check if yt-dlp is installed
check_ytdlp() {
    if command -v yt-dlp &> /dev/null; then
        print_success "yt-dlp is installed: $(yt-dlp --version)"
        return 0
    else
        return 1
    fi
}

# Create application directory
setup_app_directory() {
    APP_DIR="$HOME/.local/share/soundcloud-downloader"
    print_status "Setting up application directory: $APP_DIR"
    
    mkdir -p "$APP_DIR"
    
    # Copy the Python script
    cp "$(dirname "$0")/soundcloud_downloader.py" "$APP_DIR/"
    chmod +x "$APP_DIR/soundcloud_downloader.py"
    
    print_success "Application files copied to $APP_DIR"
}

# Install icon into XDG icon theme
install_icon() {
    print_status "Installing application icon..."
    ICON_SRC="$(dirname "$0")/assets/icon.svg"
    if [ -f "$ICON_SRC" ]; then
        for ICON_DIR in "$HOME/.local/share/icons/hicolor/scalable/apps" "$HOME/.local/share/icons/hicolor/256x256/apps"; do
            mkdir -p "$ICON_DIR"
            cp "$ICON_SRC" "$ICON_DIR/soundcloud-downloader.svg" 2>/dev/null || true
        done
        # Update icon cache if available
        if command -v gtk-update-icon-cache >/dev/null 2>&1; then
            gtk-update-icon-cache "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true
        fi
        print_success "Icon installed"
    else
        print_warning "Icon source not found at $ICON_SRC"
    fi
}

# Create desktop entry
create_desktop_entry() {
    print_status "Creating desktop entry..."
    
    DESKTOP_DIR="$HOME/.local/share/applications"
    mkdir -p "$DESKTOP_DIR"
    
    cat > "$DESKTOP_DIR/soundcloud-downloader.desktop" << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=SoundCloud Downloader
Comment=Download music from SoundCloud using yt-dlp
Exec=python3 $APP_DIR/soundcloud_downloader.py
Icon=soundcloud-downloader
Terminal=false
Categories=AudioVideo;Audio;
Keywords=soundcloud;download;music;audio;yt-dlp;
StartupNotify=true
EOF
    
    chmod +x "$DESKTOP_DIR/soundcloud-downloader.desktop"
    print_success "Desktop entry created"
}

# Create launcher script
create_launcher() {
    print_status "Creating launcher script..."
    
    BIN_DIR="$HOME/.local/bin"
    mkdir -p "$BIN_DIR"
    
    cat > "$BIN_DIR/soundcloud-downloader" << EOF
#!/bin/bash
cd "$APP_DIR"
python3 soundcloud_downloader.py "\$@"
EOF
    
    chmod +x "$BIN_DIR/soundcloud-downloader"
    print_success "Launcher script created at $BIN_DIR/soundcloud-downloader"
    
    # Add to PATH if not already there
    case ":$PATH:" in
        *":$BIN_DIR:"*) : ;; 
        *)
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
            { echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null; } || true
            print_warning "Added $BIN_DIR to PATH. Please restart your terminal or run: . ~/.bashrc"
        ;;
    esac
}

# Update desktop database
update_desktop_database() {
    print_status "Updating desktop database..."
    if command -v update-desktop-database &> /dev/null; then
        update-desktop-database "$HOME/.local/share/applications"
        print_success "Desktop database updated"
    fi
}

# Main installation process
main() {
    echo
    print_status "Starting installation..."
    
    # Check if script exists
    if [ ! -f "$(dirname "$0")/soundcloud_downloader.py" ]; then
        print_error "soundcloud_downloader.py not found in the same directory as this script"
        exit 1
    fi
    
    # Detect distribution
    detect_distro
    
    # Install dependencies
    if ! check_ytdlp; then
        install_dependencies
        if ! check_ytdlp; then
            print_error "Failed to install yt-dlp"
            exit 1
        fi
    else
        print_success "yt-dlp is already installed"
    fi
    
    # Setup application
    setup_app_directory
    install_icon
    create_desktop_entry
    create_launcher
    update_desktop_database
    
    echo
    print_success "Installation completed successfully!"
    echo
    echo "You can now:"
    echo "  • Find 'SoundCloud Downloader' in your application menu"
    echo "  • Run 'soundcloud-downloader' in terminal"
    echo "  • Run 'python3 $APP_DIR/soundcloud_downloader.py'"
    echo
    print_status "To uninstall, run: rm -rf $APP_DIR ~/.local/share/applications/soundcloud-downloader.desktop ~/.local/bin/soundcloud-downloader"
}

# Run main function
main "$@"

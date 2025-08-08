#!/bin/bash

# SoundCloud Music Downloader - Simple Launcher
# Quick launcher for the SoundCloud Downloader application

echo "🎵 SoundCloud Music Downloader"
echo "=============================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if Python 3 is available
if ! command -v python3 &> /dev/null; then
    print_error "Python 3 is not installed. Please install Python 3 first."
    echo "  Ubuntu/Debian: sudo apt install python3"
    echo "  Arch Linux: sudo pacman -S python"
    echo "  Fedora: sudo dnf install python3"
    exit 1
fi

print_info "Python 3 found: $(python3 --version)"

# Check if tkinter is available
if ! python3 -c "import tkinter" 2>/dev/null; then
    print_error "tkinter is not available. Please install python3-tk:"
    echo "  Ubuntu/Debian: sudo apt install python3-tk"
    echo "  Arch Linux: sudo pacman -S tk"
    echo "  Fedora: sudo dnf install python3-tkinter"
    exit 1
fi

print_success "tkinter is available"

# Check if yt-dlp is available
if command -v yt-dlp &> /dev/null; then
    print_success "yt-dlp found: $(yt-dlp --version)"
else
    print_warning "yt-dlp not found! The application will show installation instructions."
fi

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check if the Python script exists
if [ ! -f "$SCRIPT_DIR/soundcloud_downloader.py" ]; then
    print_error "soundcloud_downloader.py not found in $SCRIPT_DIR"
    exit 1
fi

print_info "Starting SoundCloud Music Downloader..."

# Run the Python application
cd "$SCRIPT_DIR"
python3 soundcloud_downloader.py

print_info "Application closed."

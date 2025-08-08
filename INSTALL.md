# 📦 Installation Guide

راهنمای کامل نصب SoundCloud Music Downloader

*Complete installation guide for SoundCloud Music Downloader*

## 🚀 Quick Installation (Recommended)

### Method 1: Auto Install Script
```bash
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
chmod +x install.sh
./install.sh
```

### Method 2: Simple Run
```bash
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
chmod +x run.sh
./run.sh
```

## 🔧 Manual Installation

### Step 1: Install System Dependencies

#### Ubuntu/Debian:
```bash
sudo apt update
sudo apt install python3 python3-pip python3-tk yt-dlp git
```

#### Arch Linux:
```bash
sudo pacman -S python python-pip tk yt-dlp git
```

#### Fedora:
```bash
sudo dnf install python3 python3-pip python3-tkinter yt-dlp git
```

### Step 2: Install Python Dependencies
```bash
pip3 install --user yt-dlp
```

### Step 3: Download and Run
```bash
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
python3 soundcloud_downloader.py
```

## 🐍 Python Package Installation

### Install from source:
```bash
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
pip3 install --user .
```

### Run after installation:
```bash
soundcloud-downloader
```

## 🛠️ Alternative Installation Methods

### Method 1: Direct Download
```bash
# Download only the main script
wget https://raw.githubusercontent.com/yourusername/soundcloud-downloader/main/soundcloud_downloader.py
chmod +x soundcloud_downloader.py
python3 soundcloud_downloader.py
```

### Method 2: Virtual Environment
```bash
python3 -m venv soundcloud-env
source soundcloud-env/bin/activate
pip install yt-dlp
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
python3 soundcloud_downloader.py
```

## 📋 System Requirements

### Minimum Requirements:
- **OS**: Linux (Ubuntu 18.04+, Arch Linux, Fedora 30+)
- **Python**: 3.6 or higher
- **RAM**: 512 MB
- **Storage**: 50 MB free space
- **Network**: Internet connection

### Recommended:
- **Python**: 3.8 or higher
- **RAM**: 1 GB or more
- **Storage**: 1 GB for downloads

## 🔍 Verification

After installation, verify everything works:

```bash
# Check Python
python3 --version

# Check tkinter
python3 -c "import tkinter; print('✅ tkinter OK')"

# Check yt-dlp
yt-dlp --version

# Test the application
python3 soundcloud_downloader.py
```

## 🎯 Creating Desktop Shortcut

### Manual Desktop Entry:
```bash
cat > ~/.local/share/applications/soundcloud-downloader.desktop << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=SoundCloud Downloader
Comment=Download music from SoundCloud
Exec=python3 /path/to/soundcloud_downloader.py
Icon=audio-x-generic
Terminal=false
Categories=AudioVideo;Audio;
EOF
```

## 🚨 Troubleshooting

### Common Issues:

#### "yt-dlp not found"
```bash
# Install via package manager (recommended)
sudo apt install yt-dlp  # Ubuntu/Debian
sudo pacman -S yt-dlp    # Arch Linux
sudo dnf install yt-dlp  # Fedora

# OR install via pip
pip3 install --user yt-dlp
```

#### "tkinter not available"
```bash
# Ubuntu/Debian
sudo apt install python3-tk

# Arch Linux
sudo pacman -S tk

# Fedora
sudo dnf install python3-tkinter
```

#### "Permission denied"
```bash
chmod +x soundcloud_downloader.py
chmod +x run.sh
chmod +x install.sh
```

#### "Git not found"
```bash
# Ubuntu/Debian
sudo apt install git

# Arch Linux
sudo pacman -S git

# Fedora
sudo dnf install git
```

## 🔄 Updating

### Update the application:
```bash
cd soundcloud-downloader
git pull origin main
```

### Update yt-dlp:
```bash
# Via package manager
sudo apt update && sudo apt upgrade yt-dlp  # Ubuntu/Debian
sudo pacman -Syu yt-dlp                     # Arch Linux
sudo dnf update yt-dlp                      # Fedora

# Via pip
pip3 install --user --upgrade yt-dlp
```

## 🗑️ Uninstallation

### Remove application:
```bash
# If installed via install.sh
rm -rf ~/.local/share/soundcloud-downloader
rm ~/.local/share/applications/soundcloud-downloader.desktop
rm ~/.local/bin/soundcloud-downloader

# If cloned manually
rm -rf /path/to/soundcloud-downloader
```

### Remove dependencies (optional):
```bash
pip3 uninstall yt-dlp
sudo apt remove yt-dlp python3-tk  # Ubuntu/Debian
```

## 📞 Need Help?

If you encounter issues:

1. Check this installation guide
2. Read the [troubleshooting section](#-troubleshooting)
3. Check [existing issues](https://github.com/yourusername/soundcloud-downloader/issues)
4. Create a new issue if needed

## 🎉 Ready to Use!

After successful installation, you can:
- Find the app in your applications menu
- Run `soundcloud-downloader` in terminal
- Double-click the desktop shortcut
- Run `python3 soundcloud_downloader.py` directly

Enjoy downloading your favorite music! 🎵

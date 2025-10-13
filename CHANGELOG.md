# 🚀 Release Notes

## Version 1.0.1 (2025-10-13)

### 🛠 Fixes
- Proper desktop icon install to XDG icon theme (`~/.local/share/icons/hicolor/...`) and reference via `Icon=soundcloud-downloader`.
- Desktop entry now uses `Exec=soundcloud-downloader` for portability.
- Install scripts refresh icon/desktop caches; PATH checks made `sh`-compatible.

### 📦 Other
- Added `assets/icon.svg`.
- Added `.github/copilot-instructions.md` for AI coding agents.

## Version 1.1.0 (2025-10-13)

### ✨ Feature
- Playlist duplicate-skip: new UI option “Skip already downloaded (playlist smart-skip)” uses yt-dlp `--download-archive` and `--no-overwrites` to avoid re-downloading tracks you already have. Archive path: `.sc_download_archive.txt` in the chosen download folder.

## Version 1.0.0 (2025-08-08)

### 🎉 Initial Release

First stable release of SoundCloud Music Downloader!

### ✨ Features
- **Simple GUI Interface**: Clean and user-friendly tkinter-based interface
- **Multi-format Support**: Download in MP3, M4A, and FLAC formats
- **Cross-platform**: Works on Ubuntu, Arch Linux, and Fedora
- **Auto Installation**: One-click installation script
- **Download Management**: Choose download directory and track progress
- **Real-time Logging**: See download progress and status in real-time
- **Error Handling**: Comprehensive error messages and troubleshooting
- **Desktop Integration**: Creates desktop shortcuts and menu entries

### 🔧 Technical Details
- Built with Python 3.6+ and tkinter
- Uses yt-dlp for downloading functionality
- Supports background downloads with progress tracking
- Includes metadata and thumbnail embedding
- Thread-safe GUI updates

### 📦 Installation Options
- **Auto Install Script**: `./install.sh`
- **Simple Run**: `./run.sh`
- **Manual Installation**: Follow INSTALL.md guide
- **Python Package**: `pip install .`

### 🎯 Supported Platforms
- ✅ Ubuntu 18.04+
- ✅ Debian 10+
- ✅ Arch Linux
- ✅ Manjaro
- ✅ Fedora 30+
- ✅ Other Linux distributions (with manual setup)

### 📋 Requirements
- Python 3.6 or higher
- tkinter (usually included with Python)
- yt-dlp
- Git (for installation)

### 🔍 What's Included
- `soundcloud_downloader.py` - Main application
- `install.sh` - System-wide installation script
- `run.sh` - Simple launcher
- `setup.py` - Python package setup
- `requirements.txt` - Python dependencies
- `README.md` - Complete documentation
- `INSTALL.md` - Detailed installation guide
- `CONTRIBUTING.md` - Developer guidelines
- `LICENSE` - MIT license
- `.gitignore` - Git ignore rules

### 🚀 Quick Start
```bash
git clone https://github.com/yourusername/soundcloud-downloader.git
cd soundcloud-downloader
./run.sh
```

### 🐛 Known Issues
- None currently reported

### 🔮 Planned Features for Future Releases
- Playlist download support
- Download queue management
- Custom audio quality settings
- Dark/Light theme options
- Download history
- Batch URL processing
- Configuration file support
- More audio format options

### 💬 Feedback
We welcome your feedback! Please:
- ⭐ Star the repository if you find it useful
- 🐛 Report bugs in the Issues section
- 💡 Suggest features and improvements
- 🤝 Contribute code via Pull Requests

### 📞 Support
- 📖 Read the documentation in README.md
- 🔧 Check INSTALL.md for installation help
- 💬 Open an issue for questions or problems
- 🤝 See CONTRIBUTING.md to contribute

---

**Download**: [Latest Release](https://github.com/yourusername/soundcloud-downloader/releases/latest)
**Source Code**: [GitHub Repository](https://github.com/yourusername/soundcloud-downloader)

Thank you for using SoundCloud Music Downloader! 🎵

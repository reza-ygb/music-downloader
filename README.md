# 🎵 SoundCloud Music Downloader

<div align="center">

![Python](https://img.shields.io/badge/Python-3.6+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Platform](https://img.shields.io/badge/Platform-Linux-orange.svg)
![Downloads](https://img.shields.io/github/downloads/reza-ygb/music-downloader/total)
![Stars](https://img.shields.io/github/stars/reza-ygb/music-downloader)

یک برنامه ساده با رابط گرافیکی برای دانلود موزیک از SoundCloud

*A beautiful GUI application to download music from SoundCloud using yt-dlp*

[📥 Quick Install](#-quick-start) • [� Documentation](#-features) • [🐛 Report Bug](https://github.com/reza-ygb/music-downloader/issues) • [💡 Request Feature](https://github.com/reza-ygb/music-downloader/issues)

</div>

## 🚀 One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/reza-ygb/music-downloader/main/quick-install.sh | bash
```

## 🚀 Quick Start

### Method 1: Auto Install (Recommended)
```bash
git clone https://github.com/reza-ygb/music-downloader.git
cd music-downloader
./quick-install.sh
```

### Method 2: Simple Run
```bash
git clone https://github.com/reza-ygb/music-downloader.git
cd music-downloader
./run.sh
```

## 📸 Screenshot

![SoundCloud Downloader GUI](https://via.placeholder.com/700x600/2d3748/ffffff?text=🎵+SoundCloud+Music+Downloader)

*Beautiful and user-friendly interface with modern design*

## ویژگی‌ها / Features

- 🎵 دانلود موزیک از SoundCloud در فرمت‌های مختلف (MP3, M4A, FLAC)
- 🖥️ رابط گرافیکی ساده و کاربرپسند
- 📁 انتخاب پوشه دانلود
- 📊 نمایش پیشرفت دانلود
- 🔧 سازگار با Ubuntu, Arch Linux, Fedora
- 🚀 نصب آسان بدون نیاز به AppImage

## 🔧 Requirements

- Python 3.6 or higher
- tkinter (usually comes with Python)
- yt-dlp

## نصب / Installation

### نصب خودکار / Automatic Installation

```bash
# Clone or download this repository
cd music
chmod +x install.sh
./install.sh
```

### نصب دستی / Manual Installation

#### Ubuntu/Debian:
```bash
sudo apt update
sudo apt install python3 python3-tk yt-dlp
```

#### Arch Linux:
```bash
sudo pacman -S python python-tkinter yt-dlp
```

#### Fedora:
```bash
sudo dnf install python3 python3-tkinter yt-dlp
```

سپس فایل Python را اجرا کنید:
```bash
python3 soundcloud_downloader.py
```

## استفاده / Usage
git clone https://github.com/reza-ygb/music-downloader.git
1. برنامه را باز کنید
2. لینک SoundCloud را در فیلد URL وارد کنید
3. پوشه دانلود را انتخاب کنید (اختیاری)
4. فرمت صوتی مورد نظر را انتخاب کنید
5. روی "Download Music" کلیک کنید

git clone https://github.com/reza-ygb/music-downloader.git
- `https://soundcloud.com/artist/track-name`
- `https://soundcloud.com/user/sets/playlist-name`

## فرمت‌های پشتیبانی شده / Supported Formats

- **MP3**: بهترین سازگاری، اندازه متوسط
- **M4A**: کیفیت بالا، اندازه کم
- **FLAC**: کیفیت بی‌نقص، اندازه زیاد

git clone https://github.com/reza-ygb/music-downloader.git

بعد از نصب، می‌توانید برنامه را به روش‌های زیر اجرا کنید:

1. **از منوی برنامه‌ها**: "SoundCloud Downloader" را جستجو کنید
2. **از ترمینال**: `soundcloud-downloader`
3. **مستقیم**: `python3 ~/.local/share/soundcloud-downloader/soundcloud_downloader.py`

## حذف نصب / Uninstall

```bash
rm -rf ~/.local/share/soundcloud-downloader
rm ~/.local/share/applications/soundcloud-downloader.desktop
rm ~/.local/bin/soundcloud-downloader
```

## مشکلات رایج / Troubleshooting

### yt-dlp یافت نشد
اگر پیام "yt-dlp not found" دریافت کردید:
```bash
pip3 install --user yt-dlp
```

### مجوزهای فایل
اگر فایل اجرا نمی‌شود:
python3 soundcloud_downloader.py
```bash
chmod +x soundcloud_downloader.py
chmod +x install.sh
```
```bash
# Ubuntu/Debian
sudo apt install python3-tk

# Arch Linux
sudo pacman -S tk

# Fedora
sudo dnf install python3-tkinter
```

## توسعه / Development

برنامه با Python 3 و tkinter نوشته شده است. برای تغییرات:

1. فایل `soundcloud_downloader.py` را ویرایش کنید
2. برای تست: `python3 soundcloud_downloader.py`
3. برای نصب مجدد: `./install.sh`

## لایسنس / License

MIT License - استفاده آزاد

---

**نکته**: این برنامه از yt-dlp استفاده می‌کند و فقط برای دانلود محتوای مجاز استفاده شود.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Changelog

### v1.0.0
- Initial release
- GUI interface with tkinter
- Support for MP3, M4A, FLAC formats
- Cross-platform compatibility (Ubuntu, Arch, Fedora)
- Auto-installation script

## ⭐ Show your support

Give a ⭐ if this project helped you!

## 📞 Contact

If you have any questions or suggestions, feel free to open an issue on GitHub.

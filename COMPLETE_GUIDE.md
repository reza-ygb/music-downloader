# 📋 راهنمای کامل SoundCloud Music Downloader

## 🎯 خلاصه پروژه

یک برنامه GUI زیبا و ساده برای دانلود موزیک از SoundCloud که:
- ✅ با یک خط کد نصب می‌شود
- ✅ GUI مدرن و جذاب دارد
- ✅ روی Ubuntu, Arch Linux, Fedora کار می‌کند
- ✅ آیکون در منوی برنامه‌ها می‌سازد
- ✅ نوتیفیکیشن دسکتاپ دارد

---

## 📂 ساختار فایل‌ها

### 🔧 فایل‌های اصلی:
- **`soundcloud_downloader.py`** - برنامه اصلی با GUI زیبا
- **`quick-install.sh`** - نصب کننده تک خطی 🚀
- **`run.sh`** - اجرای سریع بدون نصب
- **`install.sh`** - نصب کننده کامل سیستم

### 📖 مستندات:
- **`README.md`** - توضیحات اصلی با badges و لینک‌ها
- **`INSTALL.md`** - راهنمای مفصل نصب
- **`CONTRIBUTING.md`** - راهنمای توسعه‌دهندگان
- **`CHANGELOG.md`** - تاریخچه تغییرات
- **`GITHUB_READY.md`** - راهنمای اپلود گیت‌هاب

### ⚙️ تنظیمات:
- **`LICENSE`** - مجوز MIT
- **`.gitignore`** - فایل‌های نادیده گرفتنی
- **`requirements.txt`** - وابستگی‌های پایتون
- **`setup.py`** - نصب پکیج پایتون
- **`.github/workflows/test.yml`** - CI/CD خودکار

---

## 🎨 ویژگی‌های GUI

### طراحی مدرن:
```
🎵 SoundCloud Music Downloader
Download your favorite music easily
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🔗 SoundCloud URL
┌─────────────────────────────────────────────────────┐ 📋 Paste
│ Paste your SoundCloud link here...                 │
└─────────────────────────────────────────────────────┘

⚙️ Download Settings
📁 Save to: [/home/user/Downloads/SoundCloud    ] Browse
🎼 Format: ○ 🎵 MP3  ○ 📱 M4A  ○ 🎧 FLAC

           ⬇️ Download Music

📊 Progress
Ready to download...
[▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓]

📝 Download Log
┌─────────────────────────────────────────────────────┐
│ yt-dlp version: 2025.07.21                         │
│ Ready to download your favorite music! 🎵          │
└─────────────────────────────────────────────────────┘
```

### ویژگی‌های هوشمند:
- 📋 دکمه Paste خودکار
- 🎯 Placeholder text هوشمند
- 🔔 نوتیفیکیشن دسکتاپ
- 📁 باز کردن خودکار پوشه
- ⚡ Real-time progress tracking

---

## 🚀 روش‌های نصب

### 1️⃣ نصب تک خطی (بهترین):
```bash
curl -fsSL https://raw.githubusercontent.com/reza-ygb/music-downloader/main/quick-install.sh | bash
```

### 2️⃣ نصب دستی:
```bash
git clone https://github.com/reza-ygb/music-downloader.git
cd music-downloader
./install.sh
```

### 3️⃣ اجرای بدون نصب:
```bash
git clone https://github.com/reza-ygb/music-downloader.git
cd music-downloader
./run.sh
```

---

## 💻 نحوه کار نصب کننده

### تشخیص خودکار توزیع:
```bash
# Ubuntu/Debian
sudo apt install python3 python3-tk yt-dlp

# Arch Linux  
sudo pacman -S python python-tkinter yt-dlp

# Fedora
sudo dnf install python3 python3-tkinter yt-dlp
```

### نصب در سیستم:
- 📁 فایل‌ها در `~/.local/share/soundcloud-downloader/`
- 🔗 لانچر در `~/.local/bin/soundcloud-downloader`
- 🎯 آیکون در `~/.local/share/applications/`
- 📋 اضافه شدن به PATH

---

## 🎵 نحوه استفاده

### گام‌های ساده:
1. **باز کردن برنامه** از منوی Applications
2. **کپی کردن لینک** SoundCloud
3. **زدن دکمه Paste** یا Ctrl+V
4. **انتخاب پوشه** دانلود (اختیاری)
5. **انتخاب فرمت** (MP3, M4A, FLAC)
6. **کلیک Download** و صبر کردن!

### پشتیبانی از:
- ✅ تک آهنگ
- ✅ آلبوم‌ها
- ✅ پلی‌لیست‌ها  
- ✅ پروفایل کاربران

---

## 🔧 کد تکنیکی

### ساختار برنامه:
```python
class SoundCloudDownloader:
    def __init__(self):
        # راه‌اندازی GUI زیبا
        
    def setup_ui(self):
        # ایجاد interface مدرن
        
    def download_audio(self):
        # دانلود با yt-dlp
        
    def show_notification(self):
        # نوتیفیکیشن دسکتاپ
```

### ویژگی‌های پیشرفته:
- 🧵 Threading برای GUI responsive
- 🔄 Real-time progress tracking
- 🎨 Modern tkinter styling
- 📱 Cross-platform compatibility
- 🔔 Desktop notifications

---

## 📤 آپلود در GitHub

### مراحل:
1. **ایجاد repository**: `reza-ygb/music-downloader`
2. **آپلود همه فایل‌ها** از پوشه `/home/reza/Documents/music/`
3. **تست لینک نصب** در README
4. **اضافه کردن screenshot** (اختیاری)

### فایل‌های مهم برای آپلود:
```
✅ soundcloud_downloader.py  (برنامه اصلی)
✅ quick-install.sh          (نصب تک خطی)
✅ README.md                 (توضیحات اصلی)
✅ requirements.txt          (وابستگی‌ها)
✅ LICENSE                   (مجوز MIT)
✅ .gitignore               (تنظیمات Git)
✅ .github/workflows/        (CI/CD)
```

---

## 🎯 نتیجه کار

بعد از آپلود، کاربران می‌توانند:

### نصب تک خطی:
```bash
curl -fsSL https://raw.githubusercontent.com/reza-ygb/music-downloader/main/quick-install.sh | bash
```

### استفاده آسان:
- 🔍 جستجوی "SoundCloud Downloader" در منو
- 🎵 کپی/پیست لینک
- ⬇️ دانلود یک کلیکه
- 🔔 نوتیف وقتی تمام شد
- 📁 باز شدن پوشه خودکار

### ویژگی‌های جذاب:
- 🎨 GUI زیبا با ایموجی‌ها
- 🚀 نصب بدون دردسر
- 🔔 اعلان‌های هوشمند
- 📱 سازگاری کامل
- 🎯 کیفیت بالا

---

## 🏆 خلاصه

پروژه‌ای کامل و حرفه‌ای که:
- ✅ **GUI زیبا و کاربرپسند** دارد
- ✅ **نصب تک خطی** بدون پیچیدگی
- ✅ **روی همه Linux** کار می‌کند  
- ✅ **مستندات کامل** دارد
- ✅ **آماده استفاده** فوری است
- ✅ **منبع باز** و قابل توسعه

🎉 **آماده آپلود در GitHub!** 🎉

# Contributing to SoundCloud Music Downloader

First off, thank you for considering contributing to SoundCloud Music Downloader! 🎉

## 🤝 How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- A clear and descriptive title
- Steps to reproduce the bug
- Expected behavior vs actual behavior
- Your operating system and Python version
- Screenshots if applicable

### Suggesting Features

We welcome feature suggestions! Please create an issue with:
- A clear and descriptive title
- Detailed description of the feature
- Why this feature would be useful
- Any implementation ideas you might have

### Code Contributions

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes**
4. **Test your changes**
   ```bash
   python3 soundcloud_downloader.py
   ```
5. **Commit your changes**
   ```bash
   git commit -m "Add: your feature description"
   ```
6. **Push to your branch**
   ```bash
   git push origin feature/your-feature-name
   ```
7. **Create a Pull Request**

## 🎯 Development Guidelines

### Code Style
- Follow PEP 8 Python style guide
- Use descriptive variable and function names
- Add comments for complex logic
- Keep functions small and focused

### Testing
- Test on multiple Linux distributions (Ubuntu, Arch, Fedora)
- Ensure GUI works properly
- Test with different SoundCloud URLs
- Verify all audio formats work

### Commit Messages
Use clear and descriptive commit messages:
- `Add: new feature`
- `Fix: bug description`
- `Update: component/feature`
- `Remove: deprecated feature`

## 🔧 Development Setup

1. **Clone your fork**
   ```bash
   git clone https://github.com/yourusername/soundcloud-downloader.git
   cd soundcloud-downloader
   ```

2. **Install dependencies**
   ```bash
   # Ubuntu/Debian
   sudo apt install python3 python3-tk yt-dlp
   
   # Arch Linux
   sudo pacman -S python python-tkinter yt-dlp
   
   # Fedora
   sudo dnf install python3 python3-tkinter yt-dlp
   ```

3. **Run the application**
   ```bash
   python3 soundcloud_downloader.py
   ```

## 📋 Areas for Contribution

- **UI/UX improvements**: Better design, themes, icons
- **Features**: Playlist support, download queue, settings
- **Performance**: Faster downloads, better error handling
- **Documentation**: Better README, code comments
- **Testing**: Automated tests, CI/CD
- **Localization**: Support for more languages

## 🐛 Found an Issue?

Please check existing issues before creating a new one. If you find a similar issue, add your information to the existing thread.

## 💬 Questions?

Feel free to open an issue with the "question" label if you need help or clarification.

Thank you for contributing! 🎵

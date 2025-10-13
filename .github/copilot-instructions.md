# AI agent working notes for this repo

Purpose: a tiny GUI app to download SoundCloud audio using yt-dlp. Single-file tkinter UI, plus shell installers that integrate a desktop entry and icon into Linux environments.

Big picture
- Main app: `soundcloud_downloader.py` (tkinter + ttk). No frameworks; everything is in one module.
- Downloader engine: runs `yt-dlp` via `subprocess` (no Python lib import) and streams stdout into a GUI log.
- Installers: `install.sh` (repo/local install) and `quick-install.sh` (one-line remote install) place files under `~/.local` and create a desktop entry. Desktop integration uses `update-desktop-database` and icon cache when available.
- Packaging (optional): `setup.py` defines `console_scripts: soundcloud-downloader=soundcloud_downloader:main` for pip installs.

Core workflows (for development)
- Run locally without install: `./run.sh` (checks Python, tkinter, yt-dlp then launches).
- Edit and test: change `soundcloud_downloader.py`, then run `python3 soundcloud_downloader.py`.
- Local install to user profile: `./install.sh` (copies app to `~/.local/share/soundcloud-downloader`, creates launcher at `~/.local/bin/soundcloud-downloader`, desktop entry at `~/.local/share/applications/soundcloud-downloader.desktop`, installs app icon to XDG icon theme directories).
- One-line install: `curl -fsSL https://raw.githubusercontent.com/reza-ygb/music-downloader/main/quick-install.sh | sh`.

Important files and what they show
- `soundcloud_downloader.py`: UI layout, event handling, and download command construction. Note `download_audio()` builds an explicit `yt-dlp` CLI with `--extract-audio`, `--audio-format`, `--embed-thumbnail`, `--add-metadata`.
- `install.sh` and `quick-install.sh`: distro detection, dependency install, XDG paths, PATH edits, desktop database/icon cache refresh. Icon name is `soundcloud-downloader`.
- `soundcloud-downloader.desktop`: portable desktop entry; `Exec=soundcloud-downloader`, `Icon=soundcloud-downloader`.

Coding patterns and conventions
- Threading: downloads run in a background `threading.Thread`; all GUI updates happen via `root.after(...)` to remain thread-safe.
- Logging: use `log_message()` to append to the `ScrolledText` widget; keep UI responsive with `update_idletasks()`.
- URL validation: `validate_url()` checks presence, scheme, and `soundcloud.com` substring—mirror style if adding validators.
- UI style: ttk “clam” theme; emojis used in labels/buttons; default download dir is `~/Downloads/SoundCloud` created at startup.
- System integration: notifications via `notify-send` (best-effort); open folders with `xdg-open`.

Extending behavior (examples)
- Add a new audio option: extend the radio buttons in `setup_ui()` and accept the new value in `download_audio()`; map to valid yt-dlp `--audio-format`.
- Change output template: edit the `--output` pattern in `download_audio()`.
- Add pre/post hooks: wrap around `download_audio()` before/after the `subprocess.Popen` call.

Gotchas and debugging
- Icon missing in launcher: ensure `Icon=soundcloud-downloader` in the desktop file; installer copies `assets/icon.svg` to `~/.local/share/icons/hicolor/scalable/apps/soundcloud-downloader.svg`; run `update-desktop-database ~/.local/share/applications` and (if present) `gtk-update-icon-cache ~/.local/share/icons/hicolor`.
- App not in menu: verify desktop file at `~/.local/share/applications/soundcloud-downloader.desktop` and that it’s executable. Some DEs cache aggressively; try re-login.
- `yt-dlp` not found: scripts try package managers first; app shows install tips. Check `yt-dlp --version`.
- `tkinter` missing: install via system package (apt: `python3-tk`, pacman: `tk`, dnf: `python3-tkinter`).

External deps and expectations
- System packages: Python 3.6+, tkinter, `yt-dlp` CLI, optional `notify-send`, `xdg-open`.
- No network calls in app except invoking `yt-dlp` (which does).

Style choices to preserve
- Keep UI/strings bilingual-friendly and emoji-enhanced as in README/UI.
- Prefer CLI `yt-dlp` subprocess over Python API to stay consistent with logging and portability.

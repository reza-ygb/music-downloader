#!/usr/bin/env python3
"""
SoundCloud Music Downloader
A simple GUI application to download music from SoundCloud using yt-dlp
"""

import tkinter as tk
from tkinter import ttk, filedialog, messagebox, scrolledtext
import subprocess
import threading
import os
import sys
from pathlib import Path

class SoundCloudDownloader:
    def __init__(self, root):
        self.root = root
        self.root.title("🎵 SoundCloud Music Downloader")
        self.root.geometry("700x600")
        self.root.resizable(True, True)
        
        # Set window icon and styling
        try:
            # Try to set window icon if available
            self.root.iconname("SoundCloud Downloader")
        except:
            pass
        
        # Configure style
        self.style = ttk.Style()
        self.style.theme_use('clam')  # Use a modern theme
        
        # Set default download directory
        self.download_dir = str(Path.home() / "Downloads" / "SoundCloud")
        os.makedirs(self.download_dir, exist_ok=True)
        
        self.setup_ui()
        self.check_dependencies()
    
    def setup_ui(self):
        # Main frame with gradient-like styling
        main_frame = ttk.Frame(self.root, padding="15")
        main_frame.grid(row=0, column=0, sticky=(tk.W, tk.E, tk.N, tk.S))
        
        # Configure grid weights
        self.root.columnconfigure(0, weight=1)
        self.root.rowconfigure(0, weight=1)
        main_frame.columnconfigure(1, weight=1)
        
        # Header section with icon
        header_frame = ttk.Frame(main_frame)
        header_frame.grid(row=0, column=0, columnspan=3, sticky=(tk.W, tk.E), pady=(0, 20))
        header_frame.columnconfigure(1, weight=1)
        
        # Title with emoji and styling
        title_label = ttk.Label(header_frame, text="🎵 SoundCloud Music Downloader", 
                               font=("Arial", 18, "bold"))
        title_label.grid(row=0, column=0, columnspan=2, pady=(0, 5))
        
        subtitle_label = ttk.Label(header_frame, text="Download your favorite music easily", 
                                  font=("Arial", 10), foreground="gray")
        subtitle_label.grid(row=1, column=0, columnspan=2, pady=(0, 10))
        
        # Separator
        separator1 = ttk.Separator(main_frame, orient='horizontal')
        separator1.grid(row=1, column=0, columnspan=3, sticky=(tk.W, tk.E), pady=(0, 15))
        
        # URL input section
        url_frame = ttk.LabelFrame(main_frame, text="🔗 SoundCloud URL", padding="10")
        url_frame.grid(row=2, column=0, columnspan=3, sticky=(tk.W, tk.E), pady=5)
        url_frame.columnconfigure(0, weight=1)
        
        self.url_entry = ttk.Entry(url_frame, font=("Arial", 11), width=60)
        self.url_entry.grid(row=0, column=0, sticky=(tk.W, tk.E), padx=(0, 10))
        self.url_entry.insert(0, "Paste your SoundCloud link here...")
        self.url_entry.bind('<FocusIn>', self.on_url_focus_in)
        self.url_entry.bind('<FocusOut>', self.on_url_focus_out)
        self.url_entry.configure(foreground='gray')
        
        paste_button = ttk.Button(url_frame, text="📋 Paste", command=self.paste_url)
        paste_button.grid(row=0, column=1)
        
        # Download settings section
        settings_frame = ttk.LabelFrame(main_frame, text="⚙️ Download Settings", padding="10")
        settings_frame.grid(row=3, column=0, columnspan=3, sticky=(tk.W, tk.E), pady=5)
        settings_frame.columnconfigure(1, weight=1)
        
        # Download directory
        ttk.Label(settings_frame, text="📁 Save to:").grid(row=0, column=0, sticky=tk.W, pady=5)
        self.dir_entry = ttk.Entry(settings_frame, width=40)
        self.dir_entry.insert(0, self.download_dir)
        self.dir_entry.grid(row=0, column=1, sticky=(tk.W, tk.E), padx=(10, 5), pady=5)
        
        self.browse_button = ttk.Button(settings_frame, text="Browse", command=self.browse_directory)
        self.browse_button.grid(row=0, column=2, padx=(5, 0), pady=5)
        
        # Audio format selection with icons
        ttk.Label(settings_frame, text="🎼 Format:").grid(row=1, column=0, sticky=tk.W, pady=5)
        self.format_var = tk.StringVar(value="mp3")
        format_frame = ttk.Frame(settings_frame)
        format_frame.grid(row=1, column=1, sticky=tk.W, padx=(10, 0), pady=5)
        
        ttk.Radiobutton(format_frame, text="🎵 MP3", variable=self.format_var, value="mp3").pack(side=tk.LEFT)
        ttk.Radiobutton(format_frame, text="📱 M4A", variable=self.format_var, value="m4a").pack(side=tk.LEFT, padx=(15, 0))
        ttk.Radiobutton(format_frame, text="🎧 FLAC", variable=self.format_var, value="flac").pack(side=tk.LEFT, padx=(15, 0))
        
        # Download button with styling
        button_frame = ttk.Frame(main_frame)
        button_frame.grid(row=4, column=0, columnspan=3, pady=20)
        
        self.download_button = ttk.Button(button_frame, text="⬇️ Download Music", 
                                         command=self.start_download)
        self.download_button.grid(row=0, column=0, ipadx=20, ipady=10)
        
        # Progress section
        progress_frame = ttk.LabelFrame(main_frame, text="📊 Progress", padding="10")
        progress_frame.grid(row=5, column=0, columnspan=3, sticky=(tk.W, tk.E), pady=5)
        progress_frame.columnconfigure(0, weight=1)
        
        self.progress_var = tk.StringVar(value="Ready to download...")
        self.progress_label = ttk.Label(progress_frame, textvariable=self.progress_var, font=("Arial", 10))
        self.progress_label.grid(row=0, column=0, pady=5)
        
        self.progress_bar = ttk.Progressbar(progress_frame, mode='indeterminate')
        self.progress_bar.grid(row=1, column=0, sticky=(tk.W, tk.E), pady=5)
        
        # Output log section
        log_frame = ttk.LabelFrame(main_frame, text="📝 Download Log", padding="10")
        log_frame.grid(row=6, column=0, columnspan=3, sticky=(tk.W, tk.E, tk.N, tk.S), pady=5)
        log_frame.columnconfigure(0, weight=1)
        log_frame.rowconfigure(0, weight=1)
        
        self.log_text = scrolledtext.ScrolledText(log_frame, height=12, width=70, 
                                                 font=("Consolas", 9), wrap=tk.WORD)
        self.log_text.grid(row=0, column=0, sticky=(tk.W, tk.E, tk.N, tk.S))
        
        # Configure grid weights for resizing
        main_frame.rowconfigure(6, weight=1)
        
        # Bind Enter key to URL entry
        self.url_entry.bind('<Return>', lambda e: self.start_download())
        
        # Status bar
        self.status_bar = ttk.Label(self.root, text="Ready", relief=tk.SUNKEN, anchor=tk.W)
        self.status_bar.grid(row=1, column=0, sticky=(tk.W, tk.E))
        
    def on_url_focus_in(self, event):
        if self.url_entry.get() == "Paste your SoundCloud link here...":
            self.url_entry.delete(0, tk.END)
            self.url_entry.configure(foreground='black')
    
    def on_url_focus_out(self, event):
        if not self.url_entry.get():
            self.url_entry.insert(0, "Paste your SoundCloud link here...")
            self.url_entry.configure(foreground='gray')
    
    def paste_url(self):
        try:
            clipboard_content = self.root.clipboard_get()
            if clipboard_content:
                self.url_entry.delete(0, tk.END)
                self.url_entry.insert(0, clipboard_content)
                self.url_entry.configure(foreground='black')
        except tk.TclError:
            pass
        
    def browse_directory(self):
        directory = filedialog.askdirectory(initialdir=self.download_dir)
        if directory:
            self.download_dir = directory
            self.dir_entry.delete(0, tk.END)
            self.dir_entry.insert(0, directory)
    
    def check_dependencies(self):
        """Check if yt-dlp is installed"""
        try:
            result = subprocess.run(['yt-dlp', '--version'], 
                                  capture_output=True, text=True, timeout=5)
            if result.returncode == 0:
                self.log_message(f"yt-dlp version: {result.stdout.strip()}")
            else:
                raise subprocess.CalledProcessError(result.returncode, 'yt-dlp')
        except (subprocess.CalledProcessError, FileNotFoundError, subprocess.TimeoutExpired):
            self.log_message("⚠️ yt-dlp not found! Please install it first.")
            self.show_installation_help()
    
    def show_installation_help(self):
        help_text = """
yt-dlp is required but not installed.

To install yt-dlp:

Ubuntu/Debian:
sudo apt update && sudo apt install yt-dlp

Arch Linux:
sudo pacman -S yt-dlp

Fedora:
sudo dnf install yt-dlp

Alternative (pip):
pip3 install --user yt-dlp
        """
        messagebox.showinfo("Installation Required", help_text)
    
    def log_message(self, message):
        """Add message to log text widget"""
        self.log_text.insert(tk.END, message + "\n")
        self.log_text.see(tk.END)
        self.root.update_idletasks()
    
    def validate_url(self, url):
        """Enhanced URL validation for SoundCloud"""
        if not url.strip() or url == "Paste your SoundCloud link here...":
            return False, "Please enter a SoundCloud URL"
        
        url = url.strip()
        
        # Check if it's a valid SoundCloud URL
        if "soundcloud.com" not in url.lower():
            return False, "Please enter a valid SoundCloud URL"
        
        # Check URL format
        if not (url.startswith("http://") or url.startswith("https://")):
            return False, "URL should start with http:// or https://"
        
        return True, ""
    
    def start_download(self):
        """Start download in a separate thread"""
        url = self.url_entry.get().strip()
        
        # Update status
        self.status_bar.config(text="Validating URL...")
        
        # Validate URL
        is_valid, error_msg = self.validate_url(url)
        if not is_valid:
            messagebox.showerror("❌ Invalid URL", error_msg)
            self.status_bar.config(text="Ready")
            return
        
        # Get download directory
        download_dir = self.dir_entry.get().strip()
        if not download_dir:
            download_dir = self.download_dir
        
        # Create directory if it doesn't exist
        try:
            os.makedirs(download_dir, exist_ok=True)
        except Exception as e:
            messagebox.showerror("📁 Directory Error", f"Cannot create directory: {e}")
            self.status_bar.config(text="Ready")
            return
        
        # Update UI for download
        self.download_button.config(state='disabled', text="⏳ Downloading...")
        self.progress_bar.start(10)
        self.progress_var.set("🚀 Starting download...")
        self.status_bar.config(text="Downloading...")
        
        # Clear previous logs
        self.log_text.delete(1.0, tk.END)
        
        # Start download in thread
        thread = threading.Thread(target=self.download_audio, 
                                 args=(url, download_dir))
        thread.daemon = True
        thread.start()
    
    def download_audio(self, url, download_dir):
        """Download audio using yt-dlp"""
        try:
            audio_format = self.format_var.get()
            
            # Construct yt-dlp command
            cmd = [
                'yt-dlp',
                '--extract-audio',
                '--audio-format', audio_format,
                '--audio-quality', '0',  # Best quality
                '--output', os.path.join(download_dir, '%(title)s.%(ext)s'),
                '--embed-thumbnail',
                '--add-metadata',
                url
            ]
            
            self.log_message(f"Starting download: {url}")
            self.log_message(f"Command: {' '.join(cmd)}")
            
            # Run yt-dlp
            process = subprocess.Popen(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                text=True,
                universal_newlines=True
            )
            
            # Read output line by line
            for line in process.stdout:
                line = line.strip()
                if line:
                    self.root.after(0, self.log_message, line)
            
            # Wait for process to complete
            return_code = process.wait()
            
            if return_code == 0:
                self.root.after(0, self.download_complete, download_dir)
            else:
                self.root.after(0, self.download_error, f"Download failed with code {return_code}")
                
        except Exception as e:
            self.root.after(0, self.download_error, f"Error: {str(e)}")
    
    def download_complete(self, download_dir):
        """Called when download completes successfully"""
        self.progress_bar.stop()
        self.progress_var.set("✅ Download completed successfully!")
        self.download_button.config(state='normal', text="⬇️ Download Music")
        self.status_bar.config(text="Download completed!")
        
        self.log_message("🎉 Download completed successfully!")
        self.log_message(f"📁 Files saved to: {download_dir}")
        
        # Clear URL entry for next download
        self.url_entry.delete(0, tk.END)
        self.url_entry.insert(0, "Paste your SoundCloud link here...")
        self.url_entry.configure(foreground='gray')
        
        # Show beautiful completion notification
        result = messagebox.askyesno(
            "🎉 Download Complete!", 
            "🎵 Your music has been downloaded successfully!\n\n"
            f"📁 Saved to: {os.path.basename(download_dir)}\n\n"
            "Would you like to open the download folder?",
            icon="info"
        )
        
        if result:
            self.open_download_folder(download_dir)
        
        # Desktop notification (if available)
        self.show_desktop_notification("Download completed!", "Your SoundCloud music is ready!")
    
    def download_error(self, error_msg):
        """Called when download fails"""
        self.progress_bar.stop()
        self.progress_var.set("❌ Download failed")
        self.download_button.config(state='normal', text="⬇️ Download Music")
        self.status_bar.config(text="Download failed")
        self.log_message(f"❌ {error_msg}")
        
        messagebox.showerror(
            "❌ Download Error", 
            f"Sorry, the download failed:\n\n{error_msg}\n\n"
            "Please check the URL and try again."
        )
    
    def show_desktop_notification(self, title, message):
        """Show desktop notification if available"""
        try:
            if sys.platform == "linux":
                subprocess.run([
                    'notify-send', 
                    '--icon=audio-x-generic',
                    '--app-name=SoundCloud Downloader',
                    title, 
                    message
                ], check=False)
        except Exception:
            pass  # Notifications are optional
    
    def open_download_folder(self, folder_path):
        """Open the download folder in file manager"""
        try:
            if sys.platform == "linux":
                subprocess.run(['xdg-open', folder_path])
            elif sys.platform == "darwin":
                subprocess.run(['open', folder_path])
            elif sys.platform == "win32":
                subprocess.run(['explorer', folder_path])
        except Exception as e:
            self.log_message(f"Cannot open folder: {e}")

def main():
    root = tk.Tk()
    app = SoundCloudDownloader(root)
    
    # Set window icon if available
    try:
        # Try to set an icon (you can add an icon file later)
        pass
    except:
        pass
    
    root.mainloop()

if __name__ == "__main__":
    main()

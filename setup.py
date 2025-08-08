#!/usr/bin/env python3
"""
Setup script for SoundCloud Music Downloader
"""

from setuptools import setup, find_packages
from pathlib import Path

# Read the README file
this_directory = Path(__file__).parent
long_description = (this_directory / "README.md").read_text(encoding='utf-8')

setup(
    name="soundcloud-downloader",
    version="1.0.0",
    author="SoundCloud Downloader Team",
    description="A simple GUI application to download music from SoundCloud using yt-dlp",
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://github.com/yourusername/soundcloud-downloader",
    py_modules=["soundcloud_downloader"],
    classifiers=[
        "Development Status :: 5 - Production/Stable",
        "Intended Audience :: End Users/Desktop",
        "License :: OSI Approved :: MIT License",
        "Operating System :: POSIX :: Linux",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.6",
        "Programming Language :: Python :: 3.7",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
        "Topic :: Multimedia :: Sound/Audio",
        "Topic :: Internet :: WWW/HTTP",
    ],
    python_requires=">=3.6",
    install_requires=[
        "yt-dlp>=2023.1.6",
    ],
    entry_points={
        "console_scripts": [
            "soundcloud-downloader=soundcloud_downloader:main",
        ],
    },
    include_package_data=True,
    keywords="soundcloud, download, music, audio, yt-dlp, gui, tkinter",
)

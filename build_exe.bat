@echo off
rem Onigiri Loader - release build
rem Nuitka standalone build: native code, no internal archives in the output folder.
rem
rem Requirements:
rem   - Python 3.10+
rem   - Nuitka:  python -m pip install nuitka
rem   - A C compiler: Visual Studio Build Tools with the "Desktop development with C++" workload
cd /d "%~dp0"
python -m nuitka onigiri_loader.py --standalone --output-dir=dist_nuitka --output-filename=OnigiriLoader.exe --enable-plugin=tk-inter --windows-console-mode=disable --windows-icon-from-ico=onigiri.ico --company-name=www1047 --file-description="Onigiri Loader" --file-version=0.5.2 --copyright="Copyright (c) 2026 www1047" --product-name="Onigiri Loader" --product-version=0.5.2 --assume-yes-for-downloads
echo.
echo Done. Release folder: dist_nuitka\onigiri_loader.dist\
echo Zip the contents of that folder (flat, plus the READMEs) for distribution.
pause

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

APP="YouTube Downloader"
command -v python3 >/dev/null || { echo "Python 3 не знайдено"; exit 1; }
command -v ffmpeg >/dev/null || { echo "Встанови FFmpeg: sudo dnf install ffmpeg"; exit 1; }

rm -rf .venv build dist
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements-linux.txt

pyinstaller --noconfirm --clean --onedir --name "YouTube Downloader" \
  --collect-all yt_dlp --collect-all yt_dlp_ejs \
  --collect-all flask --collect-all werkzeug --collect-all jinja2 \
  --collect-all certifi youtube_app.py

mkdir -p "dist/$APP"
cp -f AppIcon.png "dist/$APP/" 2>/dev/null || true
cp -f launch.sh "dist/$APP/"
chmod +x "dist/$APP/launch.sh"
cat > "dist/$APP/YouTube Downloader.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=YouTube Downloader
Comment=Завантаження відео з YouTube
Exec=$PWD/dist/$APP/launch.sh
Icon=$PWD/dist/$APP/AppIcon.png
Terminal=false
Categories=AudioVideo;Network;
EOF

mkdir -p "$HOME/.local/share/applications"
cp -f "dist/$APP/YouTube Downloader.desktop" "$HOME/.local/share/applications/YouTube Downloader.desktop"
echo
echo "Готово. Запуск: dist/$APP/launch.sh"
echo "FFmpeg має бути встановлений у системі."

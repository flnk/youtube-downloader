YouTube Downloader - Linux / Fedora

Це підготовлена Linux-версія проєкту. Збірку PyInstaller потрібно виконувати
на Linux (краще безпосередньо на Fedora), оскільки PyInstaller не крос-компілює
Windows/macOS/Linux між собою.

1. Розпакуй архів.
2. Встанови системні залежності Fedora:
   sudo dnf install python3 python3-pip python3-tkinter ffmpeg
   Якщо пакет ffmpeg недоступний, спочатку налаштуй RPM Fusion.
3. У терміналі відкрий папку проєкту:
   cd YouTubeDownloader
4. Зроби скрипт виконуваним і запусти збірку:
   chmod +x build-linux.sh launch.sh
   ./build-linux.sh
5. Запуск:
   ./dist/"YouTube Downloader"/launch.sh

Застереження:
- FFmpeg береться із системи, тому має бути встановлений.
- Deno рекомендований для підтримки YouTube JavaScript challenges:
  встанови Deno окремо з офіційного джерела або через доступний пакетний менеджер.
- Застосунок відкриває локальний інтерфейс у браузері на 127.0.0.1:5000.
- Це portable PyInstaller-збірка, не RPM/AppImage пакет.

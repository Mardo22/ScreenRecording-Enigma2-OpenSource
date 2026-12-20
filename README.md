# Screen Recording 1.0 for open-source Enigma2 images

**Record what your receiver shows – the menus alone, or the menus together with the playing channel – into one video file, with your remote.**

> [!CAUTION]
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

🌐 **English** · [العربية – Arabic](README_AR.md) · Slovensky (PDF)

**Designed by Mardo22** · YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · Contact: settvbox4u@gmail.com

For about 16 years of Enigma2 – and since the first 4K receivers – you could only take a **picture** of the screen. **Screen Recording is the first plugin that records the screen itself as a real video.** It is made for tutorials: start it from the plugin menu, do what you want to show, stop it, and the finished video is saved on the hard disk. A message on the TV tells you when it is ready.

**Current version: 1.0** – compiled package for ARMv7 (the receiver does not need to build anything).

🎬 Watch the video: **[Screen Recording — record your Enigma2 screen as VIDEO](https://youtu.be/7dUEvvBFTyI)**
📺 YouTube channel: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)**
📄 User guide (PDF): English · العربية – Arabic · Slovensky *(coming with the release)*

## Three recording modes
| Mode | What is recorded | Result |
|---|---|---|
| **HD 720p** | channel + menus, 1280×720, from the receiver's hardware encoder | one MKV ready a few seconds after you stop |
| **FHD 1080p** | channel in original quality with all audio tracks + menus in 1920×1080 | merged into one MKV in the background after you stop |
| **OSD only** | only the menus / EPG / infobar (no TV picture) | a lossless `.mov` for editing, plus an MKV for the TV |

Recordings are saved in `/media/hdd/movie/ScreenRecording` (the folder can be changed in Settings).
**The TV picture is never read from the screen** – the channel is copied from the receiver's own stream.

## Screenshots (Vu+ Ultimo 4K, OpenBH 6.0)
<!-- screenshots to be chosen together; files go in docs/images/ -->
| Plugin window | Recording (menu over the channel) |
|---|---|
| ![](docs/images/01-main-window.jpg) | ![](docs/images/02-recording.jpg) |
| **Recordings list** | **Settings** |
| ![](docs/images/03-recordings.jpg) | ![](docs/images/04-settings.jpg) |
| **OSD only** | **About** |
| ![](docs/images/05-osd-only.jpg) | ![](docs/images/06-about.jpg) |

## Tested
✅ **Vu+ Ultimo 4K · OpenBlackHole 6.X.X · Python 3.14**

All three modes recorded with audio; the menus and the live channel are captured together.
Other OE-Alliance images (OpenATV, EGAMI) will be added here after testing.

## Installation
**Easiest – the installer** (telnet / SSH as root on the receiver):
```sh
wget -qO /tmp/sr-install.sh https://github.com/Mardo22/ScreenRecording-Enigma2-OpenSource/releases/latest/download/install.sh && sh /tmp/sr-install.sh
```
It finds your image, Python version and CPU type, downloads the matching package, checks its
SHA-256 and installs it. `sh /tmp/sr-install.sh --check` only checks, without installing.

**By hand:**
1. Download the package for your Python version from the latest **[Release](../../releases/latest)** (`python3 --version` shows it).
2. Copy it to `/tmp` on the receiver (FTP, user `root`).
3. `opkg install /tmp/enigma2-plugin-extensions-screenrecording_1.0_py3.14_armv7ahf-neon.ipk`
4. Restart the GUI.

Check a download by hand: `sha256sum` must match `SHA256SUMS.txt`.

## Usage
Open **Screen Recording** from the plugin list (Menu → Plugins, the blue extensions menu, or the OpenBh green panel). Then:

1. Choose a mode (**HD 720p**, **FHD 1080** or **OSD only**) and press **OK** – or the **green** button – to start.
2. A short **start delay** (2 / 5 / 10 s, `<` `>` on the remote) closes the menu, then recording begins.
3. Do what you want to show. Press the plugin's **stop** to finish; the video is saved and a message appears on the TV.
4. **Blue** = Recordings (play, delete). **Yellow** = Settings (folder, language, start delay, OSD → MKV). **MENU** = About.

## Manual (PDF)
Full illustrated user manual:
- 🇬🇧 [English](docs/manual/Screen-Recording-Manual-EN.pdf)
- 🇸🇰 [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf)
- 🇩🇪 [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)
- 🇸🇦 [العربية](docs/manual/Screen-Recording-Manual-AR.pdf)

## Requirements
`ffmpeg` (part of the images above). For **HD 720p** the receiver needs a free hardware encoder.
ARMv7 with hardware FPU (**armv7ahf-neon**), Python 3.14 or 3.13. Other Python versions, MIPS or ARM64 are not supported – the installer tells you and changes nothing.

## Credits
Designed by **Mardo22 (SetTvBox4U)**, 2026. YouTube: [SetTvBox4U](https://www.youtube.com/@SetTvBox4U).

## License
Free to use. **All rights reserved.** The plugin is distributed as compiled code only. See [LICENSE](LICENSE). Unofficial plugin.

## Disclaimer
Screen Recording records only your own receiver's screen and the channel from your own receiver's stream. It contains no channel lists, no IPTV links and no keys.

# Screen Recording 1.3.1 for open-source Enigma2 images

**Record what your receiver shows – the menus alone, or the menus together with the playing channel – into one video file, with your remote.**

> [!CAUTION]
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

🌐 **English** · [العربية – Arabic](README_AR.md) · [Slovensky (PDF)](docs/manual/Screen-Recording-Manual-SK.pdf)

**Designed by Mardo22** · YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · Contact: settvbox4u@gmail.com

For about 16 years of Enigma2 – and since the first 4K receivers – you could only take a **picture** of the screen. **Screen Recording is the first plugin that records the screen itself as a real video.** It is made for tutorials: start it from the plugin menu, do what you want to show, stop it, and the finished video is saved on the hard disk. A message on the TV tells you when it is ready.

**Current version: 1.3.1** – compiled package for ARMv7 (the receiver does not need to build anything).

## Videos
| | Full guide | Short videos |
|---|---|---|
| **English** | 🎬 [Record Your Vu+ Ultimo 4K Screen – No PC, No Capture Card (Full Plugin Guide)](https://youtu.be/CHwbxud1i9c) | [Stop filming your TV with a phone](https://youtu.be/tV5JU4Epg_U) · [3 ways to record your receiver](https://youtu.be/tzln5ahm5oE) · [From your TV to your phone](https://youtu.be/gK0owfQdrFI) |
| **العربية** | 🎬 [تسجيل شاشة Vu+ Ultimo 4K بلا كمبيوتر ولا جهاز التقاط – شرح إضافة Screen Recording](https://youtu.be/DBMWXhEvJKo) | [توقف عن تصوير التلفاز بهاتفك](https://youtu.be/an-RgEkZnt4) · [3 طرق لتسجيل شاشة جهازك](https://youtu.be/YPNG4TwLC_4) · [من التلفاز إلى هاتفك بلا كابل](https://youtu.be/rEmoKG3Egzc) |

📺 YouTube channel: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · First video (1.0): [Screen Recording — record your Enigma2 screen as VIDEO](https://youtu.be/7dUEvvBFTyI)

🌐 **Step-by-step guide on our website:** [English](https://settvbox4u.com/screen-recording/guide/) · [العربية](https://settvbox4u.com/ar/screen-recording/guide/)

📄 User guide (PDF): [English](docs/manual/Screen-Recording-Manual-EN.pdf) · [العربية](docs/manual/Screen-Recording-Manual-AR.pdf) · [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf) · [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)

## What is new in 1.3.1
- **Works on EGAMI too** – one package for Python 3.13 (EGAMI 11.0) and Python 3.14 (OpenBlackHole 6.0.005).
- **Cancel during merging** now also works on EGAMI: it stops within a few seconds and the recording parts are kept.

## What was new in 1.3
- **4K channels** can be recorded in HD 720p (25 pictures/s) or FHD 1080p (12.5 pictures/s), with menus and sound. About 2 GB of free disk space per minute is needed until the video is ready. Some encrypted 4K channels give no sound. Tested on Vu+ Ultimo 4K.
- **Online update** – when you open the plugin, it looks for a new version on GitHub and installs it only after your OK. You can switch this off in Settings. Versions 1.0 to 1.2 need one last installation by hand.

## What was new in 1.2
- **Arabic menus**, written from right to left. Languages: English, العربية, Slovensky, Deutsch.
- **Watch on phone & PC** – scan a QR code, then watch or download your recordings in the browser of your phone or computer, or open them in VLC. Only in your home network; the page has no password, so switch it off when you do not need it (it also stops by itself after 2 hours without use).
- **IPTV channels** can be recorded, in HD 720p and FHD 1080p.
- **Merging window** with progress that stays open after Stop, with clear buttons: Cancel, Exit, Recordings.
- **Safe saving** – the plugin checks that the disk really works, creates the folder and shows the free space.
- **Tuner guard** – a channel search in another plugin cannot disturb a running recording.
- New look: all options in one list, text under the colour buttons, new logo.

## Three recording modes
| Mode | What is recorded | Result |
|---|---|---|
| **HD 720p** | channel + menus, 1280×720, from the receiver's hardware encoder | one MKV ready a few seconds after you stop (IPTV: merged after stop) |
| **FHD 1080p** | channel in original quality with all audio tracks + menus in 1920×1080 | merged into one MKV in the background after you stop |
| **OSD only** | only the menus / EPG / infobar (no TV picture) | a lossless `.mov` for editing, plus an MKV for the TV |

Recordings are saved in `/media/hdd/movie/ScreenRecording` (the folder can be changed in Settings).
The channel is copied from the receiver's own stream. Only on 4K channels is the picture taken as the receiver has already decoded it for the TV.

## Screenshots (version 1.3, Vu+ Ultimo 4K, OpenBH 6.0)
| Main window | While recording |
|---|---|
| ![](docs/images/en/01-main.jpg) | ![](docs/images/en/02-rec.jpg) |

| Merging | Recordings |
|---|---|
| ![](docs/images/en/03-merge.jpg) | ![](docs/images/en/04-list.jpg) |

| On a 4K channel | Online update (example) |
|---|---|
| ![](docs/images/en/09-main-4k.jpg) | ![](docs/images/en/10-update.jpg) |

| Settings | Watch on phone & PC |
|---|---|
| ![](docs/images/en/05-set.jpg) | ![](docs/images/en/06-phone.jpg) |

| Your recordings on the phone | Open in VLC |
|---|---|
| ![](docs/images/en/07-web-list.jpg) | ![](docs/images/en/08-web-vlc.jpg) |

**Arabic menus:**

| Main window (Arabic) | Settings (Arabic) |
|---|---|
| ![](docs/images/ar/01-main.jpg) | ![](docs/images/ar/05-set.jpg) |

## Tested
✅ **Vu+ Ultimo 4K · OpenBlackHole 6.0.005 · Python 3.14**

✅ **Vu+ Ultimo 4K · EGAMI 11.0 · Python 3.13**

All three modes recorded with audio; the menus and the live channel are captured together.
Other OE-Alliance images (OpenATV) will be added here after testing.

## Installation
**Easiest – the installer** (telnet / SSH as root on the receiver):
```sh
wget -qO /tmp/sr-install.sh https://github.com/Mardo22/ScreenRecording-Enigma2-OpenSource/releases/latest/download/install.sh && sh /tmp/sr-install.sh
```
It finds your image, Python version and CPU type, downloads the matching package, checks its
SHA-256 and installs it. `sh /tmp/sr-install.sh --check` only checks, without installing.

**By hand:**
1. Download `enigma2-plugin-extensions-screenrecording_1.3.1_py3.13-3.14_armv7ahf-neon.ipk` from the latest **[Release](../../releases/latest)** – the same file for Python 3.13 and 3.14.
2. Copy it to `/tmp` on the receiver (FTP, user `root`).
3. `opkg install /tmp/enigma2-plugin-extensions-screenrecording_1.3.1_py3.13-3.14_armv7ahf-neon.ipk`
4. Restart the GUI.

Check a download by hand: `sha256sum` must match `SHA256SUMS.txt`.

## Usage
Open **Screen Recording** from the plugin list (Menu → Plugins, the blue extensions menu, or the green panel). Then:

1. Choose a mode (**HD 720p**, **FHD 1080p** or **OSD only**) and press **OK** – or the **green** button – to start.
2. A short **start delay** (2 / 5 / 10 s, `<` `>` on the remote) gives you time to close the menu, then recording begins.
3. Do what you want to show. Do not change the channel while recording.
4. Open the plugin again and press **red** (Stop). The window shows the merging, and a message on the TV tells you when the video is ready.
5. **Blue** = Recordings (play, delete). **Yellow** = Settings (start delay, merging, language, folder). **MENU** = About.

## Manual (PDF)
Full illustrated user manual:
- 🇬🇧 [English](docs/manual/Screen-Recording-Manual-EN.pdf)
- 🇸🇰 [Slovensky](docs/manual/Screen-Recording-Manual-SK.pdf)
- 🇩🇪 [Deutsch](docs/manual/Screen-Recording-Manual-DE.pdf)
- 🇸🇦 [العربية](docs/manual/Screen-Recording-Manual-AR.pdf)

## Requirements
`ffmpeg` (part of the images above). For **HD 720p** the receiver needs a free hardware encoder.
ARMv7 with hardware FPU (**armv7ahf-neon**), Python 3.13 or 3.14. Other Python versions, MIPS or ARM64 are not supported – the installer tells you and changes nothing.

## Credits
Designed by **Mardo22 (SetTvBox4U)**, 2026. YouTube: [SetTvBox4U](https://www.youtube.com/@SetTvBox4U).

## License
Free to use. **All rights reserved.** The plugin is distributed as compiled code only. See [LICENSE](LICENSE). Unofficial plugin.

## Disclaimer
Screen Recording records only your own receiver's screen and the channel from your own receiver's stream. It contains no channel lists, no IPTV links and no keys.

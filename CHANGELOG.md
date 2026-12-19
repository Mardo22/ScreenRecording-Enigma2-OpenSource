# Changelog – Screen Recording (OE-Alliance)

## 1.0 (2026-12)
- First public version.
- Three modes: HD 720p (hardware encoder), FHD 1080p (channel in original quality + menus), OSD only.
- One video file per recording, a message on the TV when it is ready.
- Start delay, Settings (folder, language, OSD → MKV: always / ask / never – default **always**), Recordings list with playback and delete.
- English, Slovak and German menus.
- Reliability:
  - The result (ready / merged / problem) is shown by the plugin itself and also via OpenWebif, so nothing is missed on images without OpenWebif.
  - The hardware encoder is put back to its normal state even after a hard stop.
  - Free disk space is checked before merging and converting, with a clear message.
  - Two recordings can no longer start at the same time (atomic lock).
- Compiled packages for ARMv7 with Python 3.14 (OpenBlackHole 6.0, OpenATV 8.0) and Python 3.13 (EGAMI 11.0).
- Installer that picks the right package and checks its SHA-256.

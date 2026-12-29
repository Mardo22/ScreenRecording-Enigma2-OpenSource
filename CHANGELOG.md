# Changelog – Screen Recording (OE-Alliance)

## 1.2 (2026-12)
- Arabic menus, written from right to left.
- Watch on phone & PC: a page in the home network with your recordings (QR code), to watch, download or open in VLC.
- IPTV channels can be recorded in HD 720p and FHD 1080p. If the server drops the connection, the plugin connects again.
- The window stays open after Stop and shows the merging. Red = Cancel (the parts are kept), Green = Exit, Blue = Recordings.
- The plugin checks that it can really write to the disk before it starts, chooses another disk when needed, and shows the free space.
- A channel search in another plugin is stopped with a message when no other tuner is free, so the recording is not disturbed.
- When the receiver clock jumps, HD 720p recording goes on; FHD 1080p and OSD only stop and save the video instead of hanging.
- New look: all options in one list, text under the colour buttons, Red = Back, Green = Save, Yellow = Change in Settings, new logo.
- New illustrated manual in English, Arabic, Slovak and German.
- Version 1.1 was only an internal test version.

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
- Compiled package for ARMv7 with Python 3.14.
- Installer that picks the right package and checks its SHA-256.

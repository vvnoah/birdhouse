# mobile-development

A portable development environment on a USB stick, for Windows and Linux PCs.
No admin rights needed on Windows.

Git holds text only: this README, the launchers and the fetch scripts.
Programs and models are downloaded once to the USB and stay out of git.

## Layout on the USB

`Library/Public` acts as home.

```
bin/        launchers (.bat for Windows, .sh for Linux)
opt/
  windows/  Portable Git, llama.cpp, Python (downloaded)
  linux/    llama.cpp (downloaded)
  models/   GGUF models, shared by both systems
projects/   your projects
documents/
downloads/
var/backups/
tmp/
```

## Start

- Windows: double-click `bin\start.bat`
- Linux: `bash bin/start.sh` (a USB stick with exFAT or NTFS has no Linux exec bits)

## Status

Step 2 of 5: layout and README. Launchers and fetch scripts come next.

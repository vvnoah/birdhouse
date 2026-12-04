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

Copy `bin/` to `Library/Public/bin` on the USB.

- Windows: double-click `bin\fetch.bat` once, then `bin\start.bat`
  - Git Bash is taken from `opt\windows\git`, or else `opt\portablegit`
  - `HOME` is the USB, so set your git name and email once there
- Linux: `bash bin/start.sh` (a USB stick with exFAT or NTFS has no Linux exec bits)

## Status

Step 3 of 5: Windows launcher and fetch (llama.cpp). Not yet tested on Windows.

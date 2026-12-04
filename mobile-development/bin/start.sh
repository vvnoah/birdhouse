#!/usr/bin/env bash
# Opens a bash shell with the tools from this USB stick.
# Start it with: bash bin/start.sh
# (exFAT/NTFS sticks have no Linux exec bits, so run it through bash.)

# ROOT is the folder above bin (Library/Public on the USB).
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# HOME on the USB, only inside this shell: .gitconfig and .bashrc travel with the stick.
export HOME="$ROOT"
export PATH="$ROOT/bin:$ROOT/opt/linux/llama.cpp:$PATH"

cd "$ROOT" || exit 1
echo "USB home: $ROOT"
echo "Type exit to leave."
exec bash -i

#!/usr/bin/env bash
# Downloads programs for Linux into opt/linux.
# Start it with: bash bin/fetch.sh
# Uses curl, sha256sum and tar. Asks before it downloads anything.
# Git and Python come from the system (on Arch: pacman), not from here.
set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Pinned version and its SHA256 checksum. Change both together.
LLAMA_TAG="b12675"
LLAMA_TGZ="llama-$LLAMA_TAG-bin-ubuntu-x64.tar.gz"
LLAMA_SHA256="c4f5ff106835e3ec8a68509bac07286318c884238cec72de4ee0753e80d35157"
LLAMA_URL="https://github.com/ggml-org/llama.cpp/releases/download/$LLAMA_TAG/$LLAMA_TGZ"
LLAMA_DIR="$ROOT/opt/linux/llama.cpp"
TGZ="$ROOT/downloads/$LLAMA_TGZ"

if [ -f "$LLAMA_DIR/$LLAMA_TAG.txt" ]; then
  echo "llama.cpp $LLAMA_TAG is already in $LLAMA_DIR"
  exit 0
fi

echo "This downloads llama.cpp $LLAMA_TAG for CPU, about 23 MB, to:"
echo "  $LLAMA_DIR"
read -r -p "Continue? [y/N] " answer
[ "$answer" = "y" ] || [ "$answer" = "Y" ] || exit 0

mkdir -p "$ROOT/downloads"
if ! curl -L --fail -o "$TGZ" "$LLAMA_URL"; then
  echo "Download failed. Nothing was changed in opt."
  exit 1
fi

if ! echo "$LLAMA_SHA256  $TGZ" | sha256sum -c --quiet; then
  echo "Checksum does not match. The file stays in downloads, nothing unpacked."
  exit 1
fi

# exFAT/NTFS cannot hold symlinks: unpack on the PC first,
# then copy to the USB with the links turned into real files (cp -L).
TMP="$(mktemp -d)"
tar -xzf "$TGZ" -C "$TMP" --strip-components=1 || { echo "Unpacking failed."; exit 1; }
mkdir -p "$LLAMA_DIR"
cp -rL "$TMP/." "$LLAMA_DIR/" || { echo "Copy to USB failed."; exit 1; }
echo "$LLAMA_URL" > "$LLAMA_DIR/$LLAMA_TAG.txt"
echo "Done: llama.cpp $LLAMA_TAG is in $LLAMA_DIR"
echo "(Temporary files left in $TMP, the system cleans them on reboot.)"

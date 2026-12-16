#!/usr/bin/env bash
set -euo pipefail

ROOT="${ANDROID_BUILD_TOP:-$PWD}"
DEST="$ROOT/kernel/rpi"

if [[ -e "$DEST/.git" ]]; then
  git -C "$DEST" fetch --depth=1 origin rpi-4.4.y
  git -C "$DEST" checkout -B rpi-4.4.y FETCH_HEAD
else
  mkdir -p "$(dirname "$DEST")"
  git clone --depth=1 --branch rpi-4.4.y https://github.com/raspberrypi/linux.git "$DEST"
fi

echo "Fetched Raspberry Pi legacy kernel branch rpi-4.4.y."
echo "This is kernel source only; it is not an Android BSP."

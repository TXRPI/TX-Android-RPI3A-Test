#!/usr/bin/env bash
set -euo pipefail

ROOT="${ANDROID_BUILD_TOP:-$PWD}"
KERNEL="$ROOT/kernel/rpi"
OUT="$KERNEL/out"
CROSS_COMPILE="${CROSS_COMPILE:-arm-linux-gnueabihf-}"

test -d "$KERNEL"
command -v "${CROSS_COMPILE}gcc" >/dev/null || {
  echo "Missing cross compiler: ${CROSS_COMPILE}gcc" >&2
  exit 1
}

mkdir -p "$OUT"
make -C "$KERNEL" O="$OUT" ARCH=arm CROSS_COMPILE="$CROSS_COMPILE" bcm2709_defconfig
make -C "$KERNEL" O="$OUT" ARCH=arm CROSS_COMPILE="$CROSS_COMPILE" -j"$(nproc)" zImage dtbs

echo "Kernel outputs:"
find "$OUT/arch/arm/boot" -maxdepth 3 \( -name zImage -o -name '*.dtb' \) -print
echo "Check the resulting DTB set and use the Pi 3B+ equivalent for a 3A+ board."

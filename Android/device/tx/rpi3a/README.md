# TX Android 6 — Raspberry Pi 3 Model A+ device tree

This is a newly authored **Android product/device configuration starter** for
`device/tx/rpi3a`. It is not a complete BSP, kernel, firmware bundle, or tested ROM.

## Target hardware
- Raspberry Pi 3 Model A+
- Broadcom BCM2837B0 / Cortex-A53
- 512 MiB RAM
- On-board 2.4/5 GHz Wi-Fi and Bluetooth
- HDMI, one USB 2.0 host port, microSD boot

The official Raspberry Pi Linux DTS identifies the board as
`raspberrypi,3-model-a-plus` and declares 512 MiB RAM. A Pi 3A+ board is not
identical to a Pi 3B+: connector layout and peripheral configuration differ.

## Android tree vs Linux Device Tree
This folder is the Android device/product tree. The Linux `.dts/.dtb` is built
from the kernel source and is a separate component. Do not mistake this folder
for a complete kernel Device Tree.

The upstream Linux DTS filename is normally:
`arch/arm/boot/dts/bcm2837-rpi-3-a-plus.dts`
(or under `arch/arm/boot/dts/broadcom/` in newer kernel layouts).

The old Android 6 kernel branch must contain a compatible DTS and its includes.
If it does not, backport the Pi 3A+ DTS and dependent DTSI changes from a
compatible Raspberry Pi kernel. A modern DTB should NOT simply be copied onto
an old 4.4 kernel: DTB/kernel bindings must match.

## Integrating
1. Place this folder at `device/tx/rpi3a` in an Android 6.0.1 source checkout.
2. Ensure the selected Android 6 manifest supplies a Raspberry Pi kernel,
   Raspberry Pi firmware, graphics/audio HALs and vendor blobs compatible with
   Marshmallow. This device tree does not supply those components.
3. Build the kernel for 32-bit ARM (`zImage`) and compile the matching
   `bcm2837-rpi-3-a-plus.dtb`.
4. Verify product variables and partition layout against the chosen Pi port.
5. Run `lunch tx_rpi3a-userdebug` only after the Android 6 tree has the required
   Raspberry Pi makefiles and dependencies.

## Current status
- Android product/device configuration: initial scaffold authored.
- Pi 3A+ Linux DTS: upstream source exists; must be integrated into the exact
  kernel revision used by the Android 6 port.
- Wi-Fi/BT firmware, GPU, audio, camera, OMX, and gralloc: not implemented here.
- Build and boot: not tested. No claim of a working Android 6 image.

## References
- Board specifications: https://www.raspberrypi.com/products/raspberry-pi-3-model-a-plus/
- Pi 3A+ Linux DTS: https://github.com/torvalds/linux/blob/master/arch/arm/boot/dts/broadcom/bcm2837-rpi-3-a-plus.dts
- Android RPi3 example device tree (Android 10, NOT Android 6):
  https://github.com/android-rpi/device_brcm_rpi3

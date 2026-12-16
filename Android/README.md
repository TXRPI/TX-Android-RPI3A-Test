# TX Android 6 — Raspberry Pi 3A+ device-tree starter

This ZIP now includes `.github/workflows/build.yml`.

## Important compatibility warning
The upstream `android-rpi/device_brcm_rpi3` package currently surfaced for this
project is on its `android10` branch. Its device makefiles, HALs and framework
integration are for Android 10, **not Android 6**. Do not add that branch to an
Android 6.0.1 source tree and expect it to build.

The older Android-for-Raspberry-Pi repositories commonly document Nougat or
Android 10. I have not verified a public, reproducible Android 6.0.1 manifest
plus Raspberry Pi 3 device package that targets the 3A+. Therefore this ZIP is
not a tested ROM and the workflow cannot honestly be preconfigured with a
known-good Android 6 manifest.

## Workflow
The workflow is manually triggered and requires:
- a verified Android 6.0.1 manifest URL,
- its Marshmallow branch,
- the lunch target actually defined by that source tree,
- the output product directory.

It runs on a self-hosted x86_64 Linux runner labelled `tx-android`.
It syncs source, checks that an RPi3 or TX RPi3A device folder exists, builds
`ramdisk`, `systemimage` and `vendorimage`, and uploads the output directory.
The existence check is not proof of branch/API compatibility.

## Existing Raspberry Pi package
Reference package: https://github.com/android-rpi/device_brcm_rpi3
Its documented branch in the inspected result is `android10`, with build target
`rpi3-eng` and outputs `ramdisk systemimage vendorimage`.
Use it as a reference for Raspberry Pi boot/HAL integration; port the required
pieces to Android 6 rather than copying the Android 10 tree wholesale.

## Pi 3A+ Device Tree note
Raspberry Pi's documentation says Model 3A+ uses the corresponding "B" device
tree variant. On a compatible firmware/kernel set, firmware normally selects
the correct DTB. The exact DTB filename must match the old kernel revision used
by the Android 6 port. Do not force a guessed DTB filename in `config.txt`.

## Status
- Android product/device skeleton: authored, unbuilt.
- GitHub Actions workflow: included, untested.
- Marshmallow manifest: not supplied because a verified compatible one has not
  been established.
- Kernel, DTB, firmware, Wi-Fi/BT, graphics/audio HALs: must come from a
  Marshmallow-compatible Raspberry Pi BSP and be validated.

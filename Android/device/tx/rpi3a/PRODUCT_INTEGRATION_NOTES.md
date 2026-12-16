# Integration checklist

- [ ] Locate a reproducible Android 6.0.1 (Marshmallow) manifest for Raspberry Pi 3.
- [ ] Confirm the device package is written for Android 6, not Android 10 or 7.1.
- [ ] Port required Pi 3 product makefiles, init, fstab, firmware and HAL configuration.
- [ ] Ensure the kernel supports BCM2837 and the Pi 3A+ board DT.
- [ ] Use the DTB expected by the selected kernel/firmware; Raspberry Pi docs note
      3A+ uses the corresponding B-model DTB variant.
- [ ] Validate 512 MiB RAM, HDMI, USB host, onboard Wi-Fi and Bluetooth.
- [ ] Confirm partition layout before generating a flashable SD image.
- [ ] Test boot on actual Pi 3A+ hardware.

This is a porting checklist, not evidence that the board currently boots Android 6.

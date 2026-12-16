LOCAL_PATH := device/tx/rpi3a

# 32-bit userspace/kernel target for the legacy Android 6 port.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi

TARGET_NO_BOOTLOADER := true
TARGET_NO_KERNEL := true
# Kernel is built separately by scripts/build_kernel.sh until the chosen
# Marshmallow BSP's kernel build integration is known.
TARGET_KERNEL_ARCH := arm
TARGET_KERNEL_SOURCE := kernel/rpi
TARGET_KERNEL_CONFIG := bcm2709_defconfig
BOARD_KERNEL_IMAGE_NAME := zImage

# Placeholder values: must be reconciled with the selected RPi Android port's
# boot flow and partition layout before building/creating an SD-card image.
BOARD_KERNEL_CMDLINE := console=ttyAMA0,115200 console=tty1 rootwait
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 805306368
BOARD_USERDATAIMAGE_PARTITION_SIZE := 1073741824
BOARD_FLASH_BLOCK_SIZE := 131072

TARGET_USERIMAGES_USE_EXT4 := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

TARGET_BOOTLOADER_BOARD_NAME := rpi3
TARGET_BOARD_PLATFORM := bcm2835

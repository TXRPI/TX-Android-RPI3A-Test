LOCAL_PATH := device/tx/rpi3a

# Raspberry Pi 3A+ is BCM2837B0 / Cortex-A53. This initial target is 32-bit
# ARM because legacy Android 6 Raspberry Pi ports commonly use a 32-bit kernel.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi

TARGET_NO_BOOTLOADER := true
TARGET_NO_KERNEL := false
TARGET_KERNEL_ARCH := arm
TARGET_KERNEL_CONFIG := bcm2709_defconfig
TARGET_KERNEL_SOURCE := kernel/rpi
BOARD_KERNEL_IMAGE_NAME := zImage

# Values below are conservative placeholders. Match them to the exact SD-card
# partition layout and mkbootimg/firmware flow of the selected Android RPi port.
BOARD_KERNEL_CMDLINE := console=ttyAMA0,115200 console=tty1 root=/dev/mmcblk0p2 rootfstype=ext4 rw rootwait
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096

BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 805306368
BOARD_USERDATAIMAGE_PARTITION_SIZE := 1073741824
BOARD_FLASH_BLOCK_SIZE := 131072

TARGET_USERIMAGES_USE_EXT4 := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

# Raspberry Pi ports commonly use firmware-managed FAT boot rather than a
# conventional Android boot partition. Confirm before using these values.
TARGET_BOOTLOADER_BOARD_NAME := rpi3a
TARGET_BOARD_PLATFORM := bcm2835

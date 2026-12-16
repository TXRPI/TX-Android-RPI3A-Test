$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, device/tx/rpi3a/device.mk)

PRODUCT_NAME := tx_rpi3a
PRODUCT_DEVICE := rpi3a
PRODUCT_BRAND := TX
PRODUCT_MODEL := TX Android Raspberry Pi 3A+
PRODUCT_MANUFACTURER := TX Projects
PRODUCT_RESTRICT_VENDOR_FILES := false

LOCAL_PATH := device/tx/rpi3a

# Base Android packages; board-specific HALs must be supplied by the selected
# Raspberry Pi Marshmallow BSP before enabling additional hardware features.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/root/fstab.rpi3a:root/fstab.rpi3a \
    $(LOCAL_PATH)/root/init.rpi3a.rc:root/init.rpi3a.rc \
    $(LOCAL_PATH)/root/ueventd.rpi3a.rc:root/ueventd.rpi3a.rc

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.board=rpi3a \
    ro.sf.lcd_density=160 \
    ro.txa.device=rpi3a \
    ro.txa.edition=Marshmallow

PRODUCT_PACKAGES += \
    audio.primary.rpi \
    hwcomposer.rpi \
    gralloc.rpi

LOCAL_PATH := device/tx/rpi3a

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/root/fstab.rpi3a:root/fstab.rpi3a \
    $(LOCAL_PATH)/root/init.rpi3a.rc:root/init.rpi3a.rc \
    $(LOCAL_PATH)/root/ueventd.rpi3a.rc:root/ueventd.rpi3a.rc

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.board=rpi3a \
    ro.sf.lcd_density=160 \
    ro.txa.device=rpi3a \
    ro.txa.edition=Marshmallow

# Do not declare audio.primary.rpi / hwcomposer.rpi / gralloc.rpi until
# compatible Android 6 HAL modules are actually present in the selected BSP.

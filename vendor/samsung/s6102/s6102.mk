# Product definition - Galaxy Y Duos on Eclair
# Built by the GitHub workflow with TARGET_PRODUCT=s6102 TARGET_BUILD_VARIANT=eng

# Plain include works on every old AOSP release (inherit-product may not)
include $(SRC_TARGET_DIR)/product/generic.mk

PRODUCT_NAME   := s6102
PRODUCT_DEVICE := s6102
PRODUCT_BRAND  := samsung
PRODUCT_MODEL  := GT-S6102
PRODUCT_MANUFACTURER := samsung

# 240x320 (QVGA) screen, so ldpi
PRODUCT_LOCALES := en_US ldpi mdpi

PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=120 \
    dalvik.vm.heapsize=24m \
    ro.secure=0 \
    persist.service.adb.enable=1 \
    debug.sf.hw=0

# Our init script and keymap
PRODUCT_COPY_FILES += \
    vendor/samsung/s6102/init.s6102.rc:root/init.s6102.rc \
    vendor/samsung/s6102/sec_key.kl:system/usr/keylayout/sec_key.kl

# Wi-Fi firmware: pull these from your stock Gingerbread ROM
# (/system/etc/wifi/) and drop them in vendor/samsung/s6102/prebuilt/
#PRODUCT_COPY_FILES += \
#    vendor/samsung/s6102/prebuilt/bcm4330_sta.bin:system/etc/wifi/bcm4330_sta.bin \
#    vendor/samsung/s6102/prebuilt/nvram_net.txt:system/etc/wifi/nvram_net.txt \
#    vendor/samsung/s6102/prebuilt/dhd.ko:system/lib/modules/dhd.ko

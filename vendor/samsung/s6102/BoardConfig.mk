\# BoardConfig.mk - Samsung Galaxy Y Duos (GT-S6102) / Android 2.1 Eclair
# Bring-up config: everything risky is stubbed so the first goal is
# "boots to launcher with adb". Re-enable pieces one at a time.
#
# NOTE: never put a "# comment" at the end of a value line in make files.
# The spaces before the # become part of the value and break checks.

# --- CPU -------------------------------------------------------------
# BCM21553 is ARMv6, but Eclair has no armv6 arch variant.
# armv5te code runs fine on ARMv6, so use that.
TARGET_ARCH_VARIANT := armv5te
TARGET_CPU_ABI := armeabi
TARGET_BOARD_PLATFORM := bcm21553

# --- What the build should NOT produce -------------------------------
# Samsung flashes the kernel (zImage with the ramdisk baked in as
# initramfs) through Odin, so we don't build a boot.img.
TARGET_NO_BOOTLOADER := true
TARGET_NO_KERNEL := true
TARGET_NO_RADIOIMAGE := true

# Eclair can only make yaffs2 images; the phone needs ext4.
# We copy /system over by hand instead.
TARGET_USERIMAGES_USE_EXT2 := false

# --- Hardware stubs for first boot -----------------------------------
# Fake audio HAL: no sound, but no crash
BOARD_USES_GENERIC_AUDIO := true
# Fake camera
USE_CAMERA_STUB := true
BOARD_HAVE_BLUETOOTH := false
# No GLES blobs: SurfaceFlinger falls back to pixelflinger (software)

# --- Wi-Fi (BCM4330, try after first boot) ---------------------------
# Uncomment once the dhd.ko from your kernel build is in /system/lib/modules
#WPA_BUILD_SUPPLICANT := true
#BOARD_WPA_SUPPLICANT_DRIVER := WEXT
#WIFI_DRIVER_MODULE_PATH := "/system/lib/modules/dhd.ko"
#WIFI_DRIVER_MODULE_NAME := "dhd"
#WIFI_DRIVER_MODULE_ARG  := "firmware_path=/system/etc/wifi/bcm4330_sta.bin nvram_path=/system/etc/wifi/nvram_net.txt"

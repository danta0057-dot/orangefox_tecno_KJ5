# BoardConfig.mk for Tecno Spark 20 (TECNO-KJ5, MT6768, GKI 5.10)
# Maintainer: DantaAI - https://github.com/danta0057-dot
# SPDX-License-Identifier: GPL-3.0-or-later

DEVICE_PATH := device/tecno/KJ5

ALLOW_MISSING_DEPENDENCIES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic

# Board
PRODUCT_PLATFORM := mt6768
TARGET_BOARD_PLATFORM := mt6768
TARGET_BOOTLOADER_BOARD_NAME := KJ5
TARGET_NO_BOOTLOADER := true

# Kernel / vendor_boot (header v4, extracted from vendor_boot_stock.img)
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_OFFSET := 0x00080000
BOARD_RAMDISK_OFFSET := 0x07c80000
BOARD_TAGS_OFFSET := 0x0bc80000
BOARD_DTB_OFFSET := 0x0bc80000
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --cmdline "$(BOARD_KERNEL_CMDLINE)"
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt/dtb
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_INCLUDE_RECOVERY_DTBO := true
# Android 14 / twrp-14: the obsolete system-root and recovery-as-boot board
# flags are intentionally not set here - neither is needed for GKI vendor_boot.
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RAMDISK_USE_LZ4 := true
AB_OTA_UPDATER := true
TARGET_RECOVERY_DEVICE_MODULES += libboot_control_client libsysutils

# We only build `mka vendorbootimage`, whose AOSP target depends solely on
# the vendor ramdisk + DTB (the kernel lives in boot.img, not vendor_boot).
# Disable the kernel target entirely so no Image/file dependency is enforced.
TARGET_NO_KERNEL := true

# Recovery ramdisk
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
BOARD_HAS_LARGE_FILESYSTEM := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TW_THEME := portrait_hdpi
TW_FRAMERATE := 60
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_NO_REAL_SDCARD := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_TOOLBOX := true
TW_INCLUDE_NTFS_3G := true
TW_NO_EXFAT_FUSE := false
TW_NO_SCREEN_BLANK := true
TW_EXCLUDE_APEX := true
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone0/temp"
TW_BATTERY_SYSFS_WAIT_SECONDS := 5
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_LIBRESETPROP := true
TW_INCLUDE_FASTBOOTD := false
TARGET_USES_MKE2FS := true
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en

# ---------------------------------------------------------------------------
# Decryption: LineageOS 23.2 / Android 16 FBE + Trustonic Keymaster 4.1
# ---------------------------------------------------------------------------
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_FSCRYPT_POLICY := 2
TW_FORCE_KEYMASTER_VER := true
# Required by fox_14.1 orangefox.mk when TW_FORCE_KEYMASTER_VER is true.
OF_DEFAULT_KEYMASTER_VERSION := 4.1
PLATFORM_VERSION := 14
PLATFORM_SECURITY_PATCH := 2026-05-01
VENDOR_SECURITY_PATCH := 2025-04-05
BOARD_USES_METADATA_PARTITION := true
BOARD_USES_METADATA_PARTITION_FOR_FBE := true

# ---------------------------------------------------------------------------
# OrangeFox flags
# ---------------------------------------------------------------------------
OF_MAINTAINER := DantaAI
FOX_MAINTAINER_PATCH_VERSION := 1
# fox_14.1 also writes additional files into recovery/root/vendor during the build;
# use the built-in OrangeFox workaround for the root/vendor symlink conflict.
OF_MANUAL_ROOT_VENDOR_ERROR_FIX := 1
OF_USE_GREEN_LED := 0
OF_SCREEN_H := 2418
OF_STATUS_H := 120
OF_STATUS_INDENT_LEFT := 72
OF_STATUS_INDENT_RIGHT := 72
OF_HIDE_NOTCH := 1
OF_CLOCK_POS := 1
OF_ALLOW_DISABLE_NAVBAR := 0
OF_USE_MAGISKBOOT := 1
OF_USE_MAGISKBOOT_FOR_ALL_PATCHES := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_USE_LZ4_COMPRESSION := 1
OF_UNBIND_SDCARD_F2FS := 1
OF_WIPE_METADATA_AFTER_DATAFORMAT := 1
OF_FORCE_DATA_FORMAT_F2FS := 1
OF_FORCE_CASEFOLDING := 1
OF_LOOP_DEVICE_ERRORS_TO_LOG := 1

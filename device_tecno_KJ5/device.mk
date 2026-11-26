# device.mk for device_tecno_KJ5
# SPDX-License-Identifier: GPL-3.0-or-later

DEVICE_PATH := device/tecno/KJ5

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

# OrangeFox flags (also mirrored in BoardConfig.mk for build-time macros)
$(call inherit-product, $(DEVICE_PATH)/fox_KJ5.mk)

PRODUCT_SHIPPING_API_LEVEL := 34
PRODUCT_TARGET_VNDK_VERSION := 34
BOARD_SHIPPING_API_LEVEL := 34
SHIPPING_API_LEVEL := 34

# HIDL wrappers that let the new TWRP vold talk to the old vendor HALs
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1 \
    android.hardware.gatekeeper@1.0

# TARGET_NO_KERNEL := true in BoardConfig.mk: vendor_boot needs no Image.

# Everything under $(DEVICE_PATH)/recovery/root/ is copied automatically by
# the TWRP/OrangeFox build system, including:
#   first_stage_ramdisk/fstab.mt6768  (byte-for-byte stock)
#   init.recovery.mt6768.rc           (touch + crypto services)
#   prop.default                      (security patch overrides)
#   twres/modules/adaptive-ts.ko      (patched touch driver)
#   lib/modules/*                     (panel/touch modules + stock module lists)
#   vendor/...                        (Trustonic keymaster/gatekeeper stack)

PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

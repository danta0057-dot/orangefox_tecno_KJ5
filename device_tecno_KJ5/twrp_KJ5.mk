# twrp_KJ5.mk - OrangeFox product for Tecno Spark 20 (KJ5)
# SPDX-License-Identifier: GPL-3.0-or-later

DEVICE_PATH := device/tecno/KJ5

$(call inherit-product, $(DEVICE_PATH)/device.mk)

PRODUCT_RELEASE_NAME := KJ5
PRODUCT_DEVICE := KJ5
PRODUCT_NAME := twrp_KJ5
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := Spark 20
PRODUCT_MANUFACTURER := TECNO

TARGET_OTA_ASSERT_DEVICE := KJ5,TECNO-KJ5

FOX_VERSION := R11.3_Unofficial
OF_MAINTAINER := DantaAI

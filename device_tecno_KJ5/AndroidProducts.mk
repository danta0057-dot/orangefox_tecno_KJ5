# AndroidProducts.mk for device_tecno_KJ5
# SPDX-License-Identifier: GPL-3.0-or-later

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_KJ5.mk \
    $(LOCAL_DIR)/fox_KJ5_lunch.mk

COMMON_LUNCH_CHOICES := \
    twrp_KJ5-user \
    twrp_KJ5-userdebug \
    twrp_KJ5-eng \
    fox_KJ5-eng

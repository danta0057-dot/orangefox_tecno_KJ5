# fox_KJ5_lunch.mk - alias product so `lunch fox_KJ5-eng` also works
# SPDX-License-Identifier: GPL-3.0-or-later

$(call inherit-product, device/tecno/KJ5/twrp_KJ5.mk)

PRODUCT_NAME := fox_KJ5
PRODUCT_DEVICE := KJ5

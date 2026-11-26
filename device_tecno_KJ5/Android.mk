# Android.mk for device_tecno_KJ5
# SPDX-License-Identifier: GPL-3.0-or-later

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),KJ5)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif

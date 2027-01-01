LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),BQ6861L)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif

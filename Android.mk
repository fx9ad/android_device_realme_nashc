#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),nashc)
include $(call all-makefiles-under,$(LOCAL_PATH))

NASHC_VENDOR_SYMLINKS := \
    $(TARGET_OUT_VENDOR)/bin/hw/android.hardware.media.c2@1.2-mediatek \
    $(TARGET_OUT_VENDOR)/lib/libmtk_drvb.so \
    $(TARGET_OUT_VENDOR)/lib64/hw/vulkan.mt6785.so \
    $(TARGET_OUT_VENDOR)/lib64/hw/gatekeeper.trustonic.so \
    $(TARGET_OUT_VENDOR)/lib64/libdpframework.so \
    $(TARGET_OUT_VENDOR)/lib64/libmtk_drvb.so \
    $(TARGET_OUT_VENDOR)/lib64/libneuron_runtime.5.so \
    $(TARGET_OUT_VENDOR)/lib64/libneuron_runtime.so \
    $(TARGET_OUT_VENDOR)/lib64/libnir_neon_driver.so \
    $(TARGET_OUT_VENDOR)/lib64/libpq_prot.so

$(TARGET_OUT_VENDOR)/bin/hw/android.hardware.media.c2@1.2-mediatek:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/bin/hw/android.hardware.media.c2@1.2-mediatek-64b $@

$(TARGET_OUT_VENDOR)/lib/libmtk_drvb.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib/mt6785/libmtk_drvb.so $@

$(TARGET_OUT_VENDOR)/lib64/hw/vulkan.mt6785.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/egl/libGLES_mali.so $@

$(TARGET_OUT_VENDOR)/lib64/hw/gatekeeper.trustonic.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/hw/libMcGatekeeper.so $@

$(TARGET_OUT_VENDOR)/lib64/libdpframework.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libdpframework.so $@

$(TARGET_OUT_VENDOR)/lib64/libmtk_drvb.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libmtk_drvb.so $@

$(TARGET_OUT_VENDOR)/lib64/libneuron_runtime.5.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libneuron_runtime.5.so $@

$(TARGET_OUT_VENDOR)/lib64/libneuron_runtime.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libneuron_runtime.so $@

$(TARGET_OUT_VENDOR)/lib64/libnir_neon_driver.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libnir_neon_driver.so $@

$(TARGET_OUT_VENDOR)/lib64/libpq_prot.so:
	@mkdir -p $(dir $@)
	@ln -sf /vendor/lib64/mt6785/libpq_prot.so $@

ALL_DEFAULT_INSTALLED_MODULES += $(NASHC_VENDOR_SYMLINKS)
endif

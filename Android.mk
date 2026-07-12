LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := samsung_vintf_fragments_copy
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_TAGS := optional
include $(BUILD_SYSTEM)/base_rules.mk

VINTF_SRC := $(LOCAL_PATH)/proprietary/etc/vintf/manifest

$(LOCAL_BUILT_MODULE): $(foreach f,$(wildcard $(VINTF_SRC)/*.xml),$(f))
	@echo "Install VINTF fragments"
	@mkdir -p $(TARGET_OUT_VENDOR)/etc/vintf/manifest
	$(hide) cp $(VINTF_SRC)/*.xml $(TARGET_OUT_VENDOR)/etc/vintf/manifest
	$(hide) touch $@

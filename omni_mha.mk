# device/huawei/mha/omni_mha.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

PRODUCT_NAME := omni_mha
PRODUCT_DEVICE := mha
PRODUCT_BRAND := Huawei
PRODUCT_MODEL := MHA-TL00
PRODUCT_MANUFACTURER := Huawei
PRODUCT_RELEASE_NAME := MHA-TL00

# 指定recovery.fstab路径
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/etc/twrp.fstab

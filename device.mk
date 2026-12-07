#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := 390dpi
PRODUCT_AAPT_PREBUILT_DPI := xxxhdpi xxhdpi xhdpi hdpi

PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom-caf/wlan \
    hardware/qcom-caf/wlan/qcwcn

# API Level
BOARD_SHIPPING_API_LEVEL := 202404
PRODUCT_SHIPPING_API_LEVEL := 35

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_module_config_primary.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_module_config_primary.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Display
TARGET_SCREEN_DENSITY := 390

# Fingerprint
PRODUCT_PACKAGES += \
    android.hardware.biometrics.face-V4-ndk.vendor \
    android.hardware.biometrics.fingerprint-V3-ndk.vendor \
    android.hardware.biometrics.common.util.vendor \
    android.hardware.biometrics.common.thread.vendor

# FM
TARGET_HAS_FM := true

PRODUCT_PACKAGES += \
    FM2

# Init
PRODUCT_PACKAGES += \
    init.mmi.overlay.rc \
    init.vendor.st21nfc.rc \
    init.oem.fingerprint2.sh

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# NFC
TARGET_USES_ST_NFC := true

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResDevice \
    LineageSdkResDevice \
    LineageSystemUIResDevice \
    NfcResDevice \
    RegulatoryOverlayXT2533-3 \
    RegulatoryOverlayXT2533-4 \
    RegulatoryOverlayXT2533-5 \
    SettingsResDevice \
    SystemUIResDevice

# Power HAL
$(call soong_config_set,qtipower,tap_to_wake_node,/sys/class/touchscreen/primary/gesture)

# Properties
PRODUCT_PACKAGES += \
    hardware.sku.XT2533-4.prop \
    hardware.sku.XT2533-5.prop

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# VINTF
ODM_MANIFEST_SKUS += d dn dne
ODM_MANIFEST_D_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_d.xml
ODM_MANIFEST_DN_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dn.xml
ODM_MANIFEST_DNE_FILES := $(LOCAL_PATH)/configs/vintf/sku/manifest_dne.xml

# Inherit from motorola sm6450-common
$(call inherit-product, device/motorola/sm6450-common/common.mk)

# Vendor
$(call inherit-product, vendor/motorola/portov/portov-vendor.mk)

# Dolby
$(call inherit-product, hardware/dolby/dolby.mk)

# Wi-Fi
TARGET_WIFI_VARIANTS := adrastea

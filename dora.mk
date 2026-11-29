#
# Product configuration for Sony Xperia X Performance (dora)
#

LOCAL_PATH := device/sony/dora

DEVICE_PATH := $(LOCAL_PATH)/config

WIFI_DRIVER_BUILT := brcmfmac

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Device specific permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml

# Sensors
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/sensors/sensor_def_qcomdev.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/sensor_def_qcomdev.conf

# Thermal
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/thermal/thermanager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/thermanager.xml

# Camera
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/camera/camera_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/camera/camera_config.xml \
    $(DEVICE_PATH)/camera/imx214_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/etc/camera/imx214_chromatix.xml \
    $(DEVICE_PATH)/camera/imx300_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/etc/camera/imx300_chromatix.xml

# Audio
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml


# NFC
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/nfc/libnfc-nxp.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nxp.conf

# NFC firmware
PRODUCT_COPY_FILES += \
    vendor/nxp/NXPNFCC_FW/pn547c2/32-Bit/libpn547_fw.so:$(TARGET_COPY_OUT_VENDOR)/lib/libpn547_fw.so \
    vendor/nxp/NXPNFCC_FW/pn547c2/64-Bit/libpn547_fw.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libpn547_fw.so

# SODP/WLAN firmware (Broadcom BCM4359, kernel-4.9 matching set)
$(call inherit-product-if-exists, vendor/broadcom/wlan/bcmdhd/firmware/bcm4359/device-bcm-vendor.mk)

# Telephony packages (AOSP)
PRODUCT_PACKAGES += \
    InCallUI \
    Stk

# Properties


# Inherit from the tone platform
$(call inherit-product, device/sony/tone-common/tone-common.mk)

# Vendor blobs (SODP Android 9.0 / kernel 4.9 binaries)
$(call inherit-product-if-exists, vendor/sony/dora/dora-vendor.mk)

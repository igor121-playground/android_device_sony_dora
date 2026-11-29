#
# Board configuration for Sony Xperia X Performance (dora / F8131 / F8132)
#

include device/sony/tone-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/dora

# Assert
TARGET_OTA_ASSERT_DEVICE := dora,dora_dsds,F8131,F8132

# Kernel
TARGET_KERNEL_CONFIG := aosp_tone_dora_defconfig

# Platform
PRODUCT_PLATFORM := tone
TARGET_BOOTLOADER_BOARD_NAME := msm8996

# Wi-Fi (BCM4359 over PCIe/brcmfmac) and NFC
WIFI_BUS := PCIE
NXP_CHIP_FW_TYPE := PN547C2

# Power HAL
TARGET_TAP_TO_WAKE_NODE := "/sys/devices/virtual/input/clearpad/wakeup_gesture"
TARGET_USES_INTERACTION_BOOST := true

# SIM
PRODUCT_DEVICE_DS := true

# Properties
TARGET_VENDOR_PROP += device/sony/dora/vendor.prop

# Inherit from the proprietary version
-include vendor/sony/dora/BoardConfigVendor.mk

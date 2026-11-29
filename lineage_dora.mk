#
# LineageOS product definition for Sony Xperia X Performance (dora)
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Device configuration (SODP q-mr1 derived)
$(call inherit-product, device/sony/dora/dora.mk)

# Common LineageOS bits
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_dora
PRODUCT_DEVICE := dora
PRODUCT_BRAND := Sony
PRODUCT_MODEL := Xperia X Performance
PRODUCT_MANUFACTURER := Sony
PRODUCT_BOARD := MSM8996
TARGET_VENDOR := Sony

PRODUCT_GMS_CLIENTID_BASE := android-sony

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME="dora_dsds" \
    PRIVATE_BUILD_DESC="dora_dsds-user 8.0.0 OPR1.170623.026 1 dev-keys"

BUILD_FINGERPRINT := "Sony/dora_dsds/dora_dsds:8.0.0/OPR1.170623.026/1:user/dev-keys"

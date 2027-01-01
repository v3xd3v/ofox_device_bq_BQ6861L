# Inherit device configuration
$(call inherit-product, device/bq/BQ6861L/device.mk)

# Inherit OrangeFox device settings
$(call inherit-product-if-exists, device/bq/BQ6861L/fox_BQ6861L.mk)

# Inherit common TWRP/OrangeFox configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Product Specifics
PRODUCT_DEVICE := BQ6861L
PRODUCT_NAME := twrp_BQ6861L
PRODUCT_BRAND := BQmobile
PRODUCT_MODEL := BQ-6861L
PRODUCT_MANUFACTURER := BQmobile

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="BQ-S33NP3.FHDJ.U.0624_1046.V6.0"

BUILD_FINGERPRINT := BQmobile/BQ6861L_RU/BQ6861L:14/UP1A.231005.007/1719197593:user/release-keys

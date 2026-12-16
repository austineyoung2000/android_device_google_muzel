#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Pixel Essentials flags must precede the RR common product.
TARGET_ENABLE_RR_PIXEL_AUDIO := true
TARGET_ENABLE_RR_PIXEL_HAPTICS := true
TARGET_ENABLE_RR_PIXEL_ADAPTIVE := true
TARGET_ENABLE_RR_PIXEL_LIVE_TRANSLATE := true
TARGET_ENABLE_RR_PIXEL_THERMALS := true
TARGET_ENABLE_RR_PIXEL_SATURATION := true
TARGET_ENABLE_RR_PIXEL_AUTO_HBM := true
TARGET_ENABLE_RR_PIXEL_NETWORK := true
TARGET_ENABLE_RR_PIXEL_INDICATORS := true

# Inherit some common stuff
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := mustang
DEVICE_PATH := device/google/muzel
VENDOR_PATH := vendor/google/mustang
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := rr_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2992
TARGET_SCREEN_WIDTH := 1344

RR_MAINTAINER := EliteDarkKaiser
WITH_GMS := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_BLUR := true
TARGET_SUPPORTS_QUICK_TAP := true

# Opt in to the managed Pixel presets in Display > Colors.
TARGET_ENABLE_RR_PIXEL_COLOR_PRESETS := true
include frameworks/base/rr/pixel-colors/enable.mk

TARGET_INCLUDE_LIVE_WALLPAPERS := true

# Enables Google Face Unlock (GFU)
TARGET_SUPPORTS_GFU := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="mustang-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildFingerprint=google/mustang/mustang:17/CP3A.261005.005/16271449:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.005/16271449:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Mustang GMS system APKs
ifeq ($(WITH_GMS),true)
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/app/GoogleExtShared/GoogleExtShared.apk \
    system/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk \
    system/priv-app/DocumentsUIGoogle/DocumentsUIGoogle.apk \
    system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk \
    system/priv-app/TagGoogle/TagGoogle.apk
endif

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
DEVICE_CODENAME := frankel
DEVICE_PATH := device/google/muzel
VENDOR_PATH := vendor/google/frankel
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := rr_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2424
TARGET_SCREEN_WIDTH := 1080

RR_MAINTAINER := EliteDarkKaiser
WITH_GMS := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_BLUR := true
TARGET_SUPPORTS_QUICK_TAP := true

# Enables Google Face Unlock (GFU)
TARGET_SUPPORTS_GFU := true

# Opt in to the managed Pixel presets in Display > Colors.
TARGET_ENABLE_RR_PIXEL_COLOR_PRESETS := true
include frameworks/base/rr/pixel-colors/enable.mk
TARGET_INCLUDE_LIVE_WALLPAPERS := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="frankel-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildFingerprint=google/frankel/frankel:17/CP3A.261005.005/16271449:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.005/16271449:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Frankel GMS system APKs
ifeq ($(WITH_GMS),true)
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/app/GoogleExtShared/GoogleExtShared.apk \
    system/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk \
    system/priv-app/DocumentsUIGoogle/DocumentsUIGoogle.apk \
    system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk \
    system/priv-app/TagGoogle/TagGoogle.apk
endif

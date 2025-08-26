PRODUCT_NAME := msm
PRODUCT_DEVICE := msm
PRODUCT_BRAND := aosp
PRODUCT_MODEL := aosp msm
PRODUCT_MANUFACTURER := aosp

# Start lean; no test suites
$(call inherit-product, build/make/target/product/core_64_bit_only.mk)

# Reference Android 15 dragonboard (adjust the file if needed)
$(call inherit-product-if-exists, device/linaro/dragonboard/device.mk)

# Build vendor and odm images
PRODUCT_BUILD_VENDOR_IMAGE := true
PRODUCT_BUILD_ODM_IMAGE := true

# Keep tests out
PRODUCT_DISABLE_TESTS := true

# Soong namespaces for our deps
PRODUCT_SOONG_NAMESPACES += \
    device/aosp/msm \
    hardware/interfaces \
    hardware/libhardware \
    hardware/google/graphics \
    hardware/google/audio \
    external/minigbm \
    external/mesa3d \
    external/angle \
    external/drm \
    frameworks/native \
    frameworks/av

# Example packages (update names to match your tree)
#PRODUCT_PACKAGES += \
#    android.hardware.graphics.allocator-V5-service \
#    android.hardware.graphics.mapper-V5-impl \
#    android.hardware.lights-service.aosp_msm \
#    android.hardware.thermal-service.aosp_msm \
#    android.hardware.audio.service \
#    angle

# VINTF fragments
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    device/aosp/msm/vintf/manifest_graphics.xml \
    device/aosp/msm/vintf/manifest_audio.xml \
    device/aosp/msm/vintf/manifest_lights.xml \
    device/aosp/msm/vintf/manifest_thermal.xml

# Permissions
PRODUCT_COPY_FILES += \
    device/aosp/msm/permissions/privapp-permissions-aosp-msm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/privapp-permissions-aosp-msm.xml

# VINTF files into vendor
PRODUCT_COPY_FILES += \
    device/aosp/msm/vintf/manifest_graphics.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vintf/manifest/manifest_graphics.xml \
    device/aosp/msm/vintf/manifest_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vintf/manifest/manifest_audio.xml \
    device/aosp/msm/vintf/manifest_lights.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vintf/manifest/manifest_lights.xml \
    device/aosp/msm/vintf/manifest_thermal.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vintf/manifest/manifest_thermal.xml

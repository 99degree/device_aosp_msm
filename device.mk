# Minimal device specifics focusing on vendor/odm image content

# Graphics preferences; tune for your stack
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.gralloc=minigbm \
    ro.hardware.egl=angle

# Example: include ANGLE config if needed
#PRODUCT_COPY_FILES += \
#    external/angle/android/angle_features.json:$(TARGET_COPY_OUT_VENDOR)/etc/angle_features.json

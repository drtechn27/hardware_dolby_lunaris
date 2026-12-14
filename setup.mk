# Infinity-X integration of the new Dolby Atmos tree
# Source: https://github.com/fogos-5-4/hardware_dolby_lunaris (Dec 2026)

# Inherit the dolby product config (Soong namespace, vendor blobs, VINTF,
# sepolicy, overlays, init rc and the LunarisDolby app)
$(call inherit-product, vendor/sony/dolby/dolby.mk)

# Dolby properties (kept from the previous MillenniumOSS integration)
PRODUCT_PRODUCT_PROPERTIES += \
    persist.vendor.audio_fx.current=dolby \
    ro.vendor.audio.dolby.dax.support=true

# Audio configs
AUDIO_FEATURE_ENABLED_DS2_DOLBY_DAP := true
TARGET_EXCLUDES_AUDIOFX := true

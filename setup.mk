# Infinity-X integration of the new Dolby Atmos tree
# Source: https://github.com/fogos-5-4/hardware_dolby_lunaris (Dec 2026)

# Inherit the dolby product config (Soong namespace, vendor blobs, VINTF,
# sepolicy, overlays, init rc and the LunarisDolby app)
$(call inherit-product, vendor/sony/dolby/dolby.mk)

# Dolby properties (kept from the previous MillenniumOSS integration)
PRODUCT_PRODUCT_PROPERTIES += \
    persist.vendor.audio_fx.current=dolby \
    ro.vendor.audio.dolby.dax.support=true \
    ro.audio.monitorWindowRotation=true


# Audio configs
AUDIO_FEATURE_ENABLED_DS2_DOLBY_DAP := true
TARGET_EXCLUDES_AUDIOFX := true
# NOTE: the DS2/DAX properties (ro.vendor.dolby.dax.version,
# vendor.audio.dolby.ds2.enabled, vendor.audio.dolby.ds2.hardbypass) and the
# /vendor/etc/dolby/dax-default.xml install come from vendor/sony/dolby/dolby.mk
# - they must not be repeated here or the build aborts with
# "found duplicate sysprop assignments".

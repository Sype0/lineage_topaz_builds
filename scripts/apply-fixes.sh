#!/bin/bash
# Local fixes needed to build vanilla LineageOS 24.0 for topaz with the
# manifest in local_manifests/topaz.xml. Run from the source root after
# `repo sync` and before `source build/envsetup.sh`.
set -e

# 1) device/xiaomi/topaz declares a soong_namespace, so the aconfig value set
#    under release/aconfig/cp2a is hidden from powerhal_flags-aconfig:
#    "depends on undefined module aconfig_value_set-topaz-cp2a".
#    Move it outside the namespace.
if [ -d device/xiaomi/topaz/release/aconfig/cp2a ]; then
    mkdir -p device/xiaomi/topaz-release-aconfig
    mv device/xiaomi/topaz/release/aconfig/cp2a device/xiaomi/topaz-release-aconfig/cp2a
fi

# 2) st-hal-ar-legacy builds sound_trigger.primary.bengal from source, but
#    liblisten_headers / ListenSoundModel are missing. The device ships the
#    prebuilt .so from the vendor tree, so disable the source module.
f=vendor/qcom/opensource/audio-hal/st-hal-ar-legacy/Android.bp
[ -f "$f" ] && mv "$f" "$f.disabled"

# 3) The device vendorsetup.sh deletes hardware/qcom-caf/<other platforms>
#    on every envsetup, so `repo manifest -r` fails in build-manifest.xml
#    (rev-parse on a removed project). Generate the manifest without -r.
sed -i 's/repo manifest -o - -r/repo manifest -o -/' vendor/lineage/build/tasks/build-manifest_xml.mk

echo "fixes applied"

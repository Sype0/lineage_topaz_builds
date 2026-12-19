#!/bin/bash
# Vanilla LineageOS 24.0 (Android 17) for topaz, shallow source (--depth=1).
# Usage: scripts/build.sh <source dir>     (SKIP_SYNC=1 to reuse a synced tree)
set -eo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd)
SRC=${1:?source dir}
mkdir -p "$SRC" && cd "$SRC"

if [ -z "$SKIP_SYNC" ]; then
    repo init --depth=1 -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs --no-clone-bundle
    mkdir -p .repo/local_manifests
    cp "$HERE/local_manifests/topaz.xml" .repo/local_manifests/topaz.xml
    for i in 1 2 3; do
        repo sync -c -j16 --no-tags --no-clone-bundle --optimized-fetch --force-sync --fail-fast && break
        [ $i = 3 ] && exit 1; sleep 30
    done
    bash "$HERE/scripts/apply-fixes.sh"
fi

set +e   # envsetup is not -e safe
source build/envsetup.sh
breakfast topaz userdebug || exit 1
m bacon -j"$(nproc)" || exit 1
ls -l out/target/product/topaz/lineage-*.zip

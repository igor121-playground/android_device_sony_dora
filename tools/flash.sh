#!/usr/bin/env bash
#
# Flash a LineageOS 18.1 build for Sony Xperia X Performance (dora / F8131 /
# F8132) built with the SODP msm-4.9 kernel.
#
# Partition mapping (dora / F8132):
#   boot          <- boot.img
#   FOTAKernel    <- recovery.img   (exposed as "recovery" by the Sony bootloader)
#   system        <- system.img
#   oem (400 MiB) <- vendor.img     (there is no separate vendor partition)
#
# Usage:
#   ./device/sony/dora/tools/flash.sh [path-to-product-out]
#
set -euo pipefail

TOP="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
PRODUCT_OUT="${1:-${TOP}/out/target/product/dora}"

need() {
    [ -f "$1" ] || { echo "missing $1 -- build first (mka bacon)" >&2; exit 1; }
}

need "${PRODUCT_OUT}/boot.img"
need "${PRODUCT_OUT}/system.img"
need "${PRODUCT_OUT}/vendor.img"

echo "Waiting for a device in fastboot mode..."
fastboot devices | grep -q . || { echo "no fastboot device" >&2; exit 1; }

echo "==> boot.img"
fastboot flash boot "${PRODUCT_OUT}/boot.img"

if [ -f "${PRODUCT_OUT}/recovery.img" ]; then
    echo "==> recovery.img (FOTAKernel)"
    fastboot flash recovery "${PRODUCT_OUT}/recovery.img" \
        || fastboot flash FOTAKernel "${PRODUCT_OUT}/recovery.img"
fi

echo "==> system.img"
fastboot flash system "${PRODUCT_OUT}/system.img"

echo "==> vendor.img -> oem"
fastboot flash oem "${PRODUCT_OUT}/vendor.img"

cat <<'EOF'

Done flashing.

The first boot after switching from a stock ROM (or from a previous ROM that
used a different encryption scheme) *requires* a data wipe:

    fastboot -w
    # or: fastboot format userdata

Then:

    fastboot reboot

If the device hangs on the Sony logo, capture the kernel log:
  - enter the TWRP in ~/sony/CVE-2019-2215 (fastboot flash boot boot.img),
    then pull /sys/fs/pstore/console-ramoops-0;
  - or use `fastboot oem ...`/uart if available.
EOF

#!/usr/bin/env bash
#
# Run this after *any* change to the kernel, its DTB/DTS or (if ever used) the
# DTBO.  The kernel build products and the ramdisk are cached inside
# out/target/product/dora/obj, and LineageOS does not notice changes in
# TARGET_KERNEL_SOURCE on its own.
#
# Usage:  ./device/sony/dora/tools/clean-for-kernel-change.sh
#
set -euo pipefail

TOP="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
OUT_DIR="${OUT_DIR:-${TOP}/out}"
PRODUCT_OUT="${OUT_DIR}/target/product/dora"

if [ ! -d "${PRODUCT_OUT}" ]; then
    echo "Nothing to do: ${PRODUCT_OUT} does not exist."
    exit 0
fi

echo "Removing ${PRODUCT_OUT}/obj"
rm -rf "${PRODUCT_OUT}/obj"

echo "Removing stale images/ramdisks"
rm -f "${PRODUCT_OUT}/boot.img" \
      "${PRODUCT_OUT}/recovery.img" \
      "${PRODUCT_OUT}/ramdisk.img" \
      "${PRODUCT_OUT}/ramdisk-recovery.img" \
      "${PRODUCT_OUT}/kernel" \
      "${PRODUCT_OUT}/dtb.img"

echo "Done.  Re-run: source build/envsetup.sh && lunch lineage_dora-userdebug && mka bacon"

# LineageOS 18.1 for Sony Xperia X Performance (`dora` / F8131 / F8132)

This device tree was built from the **Sony Open Devices Project (SODP) `q-mr1`
trees** (`device/sony/common`, `device/sony/tone`, `device/sony/dora`) and the
**SODP msm-4.9 kernel** (`aosp/LE.UM.2.3.2.r1.4`, Linux 4.9.230).

It uses:

| Piece | Source |
|---|---|
| Device configuration | SODP `q-mr1`, adapted to LineageOS 18.1 |
| Kernel | `sonyxperiadev/kernel` @ `aosp/LE.UM.2.3.2.r1.4` (`kernel/sony/msm-4.9/source`) |
| Firmware / vendor blobs | SODP `SW_binaries_for_Xperia_Android_9.0_2.3.2_v9_tone` (internal version `9_4.9_tone_v9`, the k4.9 release) |
| Wi-Fi firmware | `sonyxperiadev/vendor-broadcom-wlan` (BCM4359) |
| NFC firmware | `NXPNFCCProject/NXPNFCC_FW` (PN547) |
| Platform HALs | LineageOS 18.1 (`hardware/qcom-caf/msm8996`, `hardware/qcom/*`, `vendor/qcom/opensource/*`) |

**No file is taken from a Sony stock ROM.** Everything is either SODP/AOSP
source or the SODP binary release that matches this kernel.

## Partition layout

dora has **no vendor partition**.  LineageOS 18.1 is Treble-only, so the
400 MiB `oem` partition is used as `/vendor`:

| Partition | Used for |
|---|---|
| `system` (7.3 GiB) | `/system` (includes `/system/product`, `/system/system_ext`) |
| `oem` (400 MiB) | `/vendor` |
| `boot` | kernel + first-stage ramdisk |
| `FOTAKernel` (64 MiB) | recovery |
| `userdata` | `/data` |

## Two-stage init (2SI)

The build does **not** set `BOARD_BUILD_SYSTEM_ROOT_IMAGE`; Android 11 two-stage
init is used:

* `boot.img` contains a small ramdisk with the first-stage `init` and
  `fstab.qcom` (the `first_stage_mount` entries live there).
* `recovery.img` uses the same fstab (`TARGET_RECOVERY_FSTAB := fstab.qcom`).
* First-stage init mounts `/system` and `/vendor` *before* switching root.
* The first-stage fstab uses the absolute platform paths
  (`/dev/block/platform/soc/7464900.sdhci/by-name/*`), which init creates for
  the `first_stage_mount` entries before mounting them.
* The `android,fstab` node that SODP puts in the msm8996-tone DTB has been
  **removed** (`arch/arm64/boot/dts/qcom/msm8996-tone-common.dtsi`).  Otherwise
  first-stage init would prefer it over the ramdisk fstab, and the stock node
  requests dm-verity (`wait,verify`) and mounts `oem` as `/odm`.

### `/dev/block/bootdevice`

The fstab, OTA updater and recovery use the absolute platform paths
(`/dev/block/platform/soc/7464900.sdhci/by-name/*`), which init/ueventd creates
while processing the block uevents - no dependency on the bootdevice alias for
mounting.

Android 11 init no longer creates `/dev/block/bootdevice`, but the SODP
userspace (`rmt_storage`, `qseecomd`, `tad_static`, ...) hardcodes it, so the
device init scripts create it in `on init` (after ueventd coldboot, before any
service):

```
wait /dev/block/platform/soc/${ro.boot.bootdevice}
symlink /dev/block/platform/soc/${ro.boot.bootdevice} /dev/block/bootdevice
```

This is present in both `init.qcom.rc` and `init.recovery.qcom.rc`.

`androidboot.boot_devices=soc/7464900.sdhci` is only used to also create the
generic `/dev/block/by-name/*` links (the `soc/` prefix is required for that).

### /misc

The bootloader control block lives on the `apps_log` partition on dora, so
`/misc` is mapped to `/dev/block/bootdevice/by-name/apps_log`.

## Building

```
cd /home/igor/los18
source build/envsetup.sh
lunch lineage_dora-userdebug
mka bacon -j16
```

Blobs are regenerated with:

```
./device/sony/tone-common/tools/extract-sodp-blobs.sh \
    ~/sony/SW_binaries_for_Xperia_Android_9.0_2.3.2_v9_tone.zip
```

### After changing the kernel, DTS/DTB or DTBO

```
./device/sony/dora/tools/clean-for-kernel-change.sh
mka bacon -j16
```

## Flashing

```
./device/sony/dora/tools/flash.sh
fastboot -w          # required when coming from stock / another encryption scheme
fastboot reboot
```

The build is SELinux **permissive** for bring-up
(`androidboot.selinux=permissive`).  Once the device boots cleanly, remove that
from `tone-common/BoardConfigCommon.mk`.

## Status / known gaps

Working towards a first boot: display, audio, Wi-Fi/BT, storage, USB, lights,
power HAL, sensors and keymaster are wired up.  Camera, NFC HCI, GNSS and
telephony/IMS are not enabled yet (their HALs need additional porting work);
the configuration files and blobs are already in place.
Display, wifi/bt, storage, usb, lights, powerhal, sensors, keymaster, camera, nfc, gnss, telephony (RIL) works. IMS is missing and last time i tried pulling it from stock i didn't get anywhere.

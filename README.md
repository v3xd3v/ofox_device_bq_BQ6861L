# OrangeFox Recovery Device Tree — BQ-6861L (MT6789)

Bring-up tree for **BQ-6861L** (MediaTek Helio G99 / MT6789, GKI `5.10.205-android12-9`, `vendor_boot` header v4, 64 MiB).

## Notes
- Recovery resides inside `vendor_boot_a` (no dedicated `recovery` partition).
- Native `dtb.img` (`187633` B) and all 176 modules from stock `vendor_boot_a` are included.
- Touch driver `ilitek_v3.ko` (from `vendor_dlkm_a`, paired with `panel-tddi-ili7807s-vdo-boe-120hz-6382.ko`) is added and loaded on `on boot`.
- `TW_INCLUDE_CRYPTO` is disabled for initial bring-up (Android 17 GSI on vendor SDK 31).

## Build (GitHub Actions)
Push this directory to a GitHub repository on branch `fox_12.1` and trigger the **Build OrangeFox** workflow.

## Flash & Rollback
```bash
# Always keep your stock backup:
# FlashDeckBackups/generic_20261230_210405/vendor_boot_a.img

fastboot flash vendor_boot_a vendor_boot.img
fastboot reboot recovery

# Rollback if needed:
fastboot flash vendor_boot_a vendor_boot_a.img
```

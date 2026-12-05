# Android 2.1 Eclair for Samsung Galaxy Y Duos (GT-S6102)

Experimental port. Built automatically with GitHub Actions, so nothing
is built on your own PC.

## How to build
1. Go to the **Actions** tab of this repo.
2. Pick **Build Eclair for GT-S6102** and press **Run workflow**.
3. Wait (roughly 1 to 3 hours).
4. Open the finished run and download from **Artifacts**:
   - `eclair-system`: the /system files for the phone
   - `eclair-ramdisk-root`: the ramdisk to build into the kernel
   - `build-log`: if it failed, the errors are at the end

## Files
- `vendor/samsung/s6102/`: device tree (phone-specific config)
- `scripts/patches.sh`: fixes for building old Eclair on modern machines
- `scripts/build-in-container.sh`: the build itself, in Ubuntu 12.04
- `.github/workflows/build.yml`: tells GitHub how to run it all

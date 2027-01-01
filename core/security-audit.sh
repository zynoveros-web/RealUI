#!/system/bin/sh
# Conservative, read-only environment checks; this is not a malware scanner.
prop() { getprop "$1" 2>/dev/null | tr -d '\r'; }
echo "=== RealUI security diagnostics (read-only) ==="
[ -d /data/adb ] && echo "ADB_ROOT_DIR=present" || echo "ADB_ROOT_DIR=not-detected"
[ -d /data/adb/ksu ] && echo "KERNELSU_DATA=present" || echo "KERNELSU_DATA=not-detected"
[ -n "$(prop ro.boot.verifiedbootstate)" ] && echo "VERIFIED_BOOT=$(prop ro.boot.verifiedbootstate)" || echo "VERIFIED_BOOT=unavailable"
[ -n "$(prop ro.boot.flash.locked)" ] && echo "BOOTLOADER_LOCK=$(prop ro.boot.flash.locked)" || echo "BOOTLOADER_LOCK=unavailable"
[ -n "$(prop ro.build.tags)" ] && echo "BUILD_TAGS=$(prop ro.build.tags)" || echo "BUILD_TAGS=unavailable"
echo "NOTE=These indicators do not establish that a device is secure or malware-free."

#!/system/bin/sh
# Read-only capability checks. A detected interface is not proof that changing it is safe.
prop() { getprop "$1" 2>/dev/null | tr -d '\r'; }
has_exec() { command -v "$1" >/dev/null 2>&1; }
echo "=== RealUI capability report ==="
echo "DEVICE_BRAND=$(prop ro.product.brand)"
echo "DEVICE_MANUFACTURER=$(prop ro.product.manufacturer)"
echo "DEVICE_MODEL=$(prop ro.product.model)"
echo "DEVICE_CODE=$(prop ro.product.device)"
echo "ANDROID_RELEASE=$(prop ro.build.version.release)"
echo "ANDROID_SDK=$(prop ro.build.version.sdk)"
echo "KERNEL=$(uname -r 2>/dev/null)"
echo "ARCH=$(uname -m 2>/dev/null)"
echo "KERNELSU_PROPERTY=$(prop ro.ksu.version)"
if [ -n "$(prop ro.ksu.version)" ] || [ -n "${KSU:-}" ]; then echo "KERNELSU=detected"; else echo "KERNELSU=not-confirmed"; fi
if [ -d /sys/devices/system/cpu ]; then echo "CPU_SYSFS=present"; else echo "CPU_SYSFS=absent"; fi
if [ -d /sys/class/power_supply ]; then echo "POWER_SUPPLY_SYSFS=present"; else echo "POWER_SUPPLY_SYSFS=absent"; fi
if [ -d /sys/class/net ]; then echo "NETWORK_SYSFS=present"; else echo "NETWORK_SYSFS=absent"; fi
if [ -r /proc/uptime ]; then echo "PROC_UPTIME=readable"; else echo "PROC_UPTIME=unavailable"; fi
echo "NOTE=Read-only presence checks only; no tuning interface is modified."

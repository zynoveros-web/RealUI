#!/system/bin/sh
# Read-only live monitor. Never writes to sysfs or changes device settings.
read_file() { [ -r "$1" ] && { IFS= read -r value < "$1"; printf '%s' "$value"; } || printf 'unavailable'; }
first_match() { for file in "$@"; do [ -r "$file" ] && { IFS= read -r value < "$file"; printf '%s' "$value"; return; }; done; printf 'unavailable'; }
clean() { printf '%s' "$1" | tr '\n\r=' '   '; }
echo "=== RealUI live monitor (read-only) ==="
echo "BATTERY_PERCENT=$(clean "$(first_match /sys/class/power_supply/battery/capacity")")"
echo "BATTERY_STATUS=$(clean "$(first_match /sys/class/power_supply/battery/status")")"
echo "BATTERY_TEMP_RAW=$(clean "$(first_match /sys/class/power_supply/battery/temp")")"
echo "CPU_FREQ_KHZ=$(clean "$(first_match /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq /sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_cur_freq")")"
echo "MEMORY=$(clean "$(awk '/MemTotal:|MemAvailable:/ {printf "%s%s ", $2, $3}' /proc/meminfo 2>/dev/null)")"
echo "UPTIME=$(clean "$(first_match /proc/uptime)")"
echo "THERMAL_ZONES=$(find /sys/class/thermal -maxdepth 1 -type d -name 'thermal_zone*' 2>/dev/null | wc -l | tr -d ' ')"
echo "NOTE=Sensor values are device-reported and may be unavailable or vendor-scaled."

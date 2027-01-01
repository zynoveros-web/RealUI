#!/system/bin/sh
# Read-only live monitor. Never writes to sysfs or changes device settings.
first_match() {
  for file in "$@"; do
    if [ -r "$file" ]; then
      IFS= read -r value < "$file"
      printf '%s' "$value"
      return 0
    fi
  done
  printf 'unavailable'
}
clean() {
  printf '%s' "$1" | tr '\n\r=' '   '
}
battery="$(first_match /sys/class/power_supply/battery/capacity)"
status="$(first_match /sys/class/power_supply/battery/status)"
temperature="$(first_match /sys/class/power_supply/battery/temp)"
frequency="$(first_match /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq /sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_cur_freq)"
memory="$(awk '/MemTotal:|MemAvailable:/ {printf "%s%s ", $2, $3}' /proc/meminfo 2>/dev/null)"
uptime="$(first_match /proc/uptime)"
thermal="$(find /sys/class/thermal -maxdepth 1 -type d -name 'thermal_zone*' 2>/dev/null | wc -l | tr -d ' ')"
echo "=== RealUI live monitor (read-only) ==="
echo "BATTERY_PERCENT=$(clean "$battery")"
echo "BATTERY_STATUS=$(clean "$status")"
echo "BATTERY_TEMP_RAW=$(clean "$temperature")"
echo "CPU_FREQ_KHZ=$(clean "$frequency")"
echo "MEMORY=$(clean "$memory")"
echo "UPTIME=$(clean "$uptime")"
echo "THERMAL_ZONES=$(clean "$thermal")"
echo "NOTE=Sensor values are device-reported and may be unavailable or vendor-scaled."

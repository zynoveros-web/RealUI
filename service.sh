#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
(
  sleep 20
  "$MODDIR/core/device-detect.sh" > "$MODDIR/logs/device-report.txt" 2>&1
  date '+%Y-%m-%d %H:%M:%S' > "$MODDIR/logs/last-service-run.txt"
) &

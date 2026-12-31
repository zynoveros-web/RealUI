#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
"$MODDIR/core/device-detect.sh" > "$MODDIR/logs/boot-report.txt" 2>&1

#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
{
  echo "RealUI diagnostic report"
  date
  echo
  "$MODDIR/core/device-detect.sh"
} > "$MODDIR/logs/manual-report.txt" 2>&1

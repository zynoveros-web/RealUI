#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
{
  sh "$MODDIR/core/device-detect.sh"
  echo
  sh "$MODDIR/core/capabilities.sh"
  echo
  sh "$MODDIR/core/live-monitor.sh"
  echo
  sh "$MODDIR/core/security-audit.sh"
  echo
  sh "$MODDIR/core/feature-engine.sh"
} > "$MODDIR/logs/boot-report.txt" 2>&1

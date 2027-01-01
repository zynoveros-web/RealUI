#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
{
  echo "REALUI 1.1.0 DIAGNOSTIC REPORT"
  date
  echo
  sh "$MODDIR/core/device-detect.sh"
  echo
  sh "$MODDIR/core/capabilities.sh"
  echo
  sh "$MODDIR/core/live-monitor.sh"
  echo
  sh "$MODDIR/core/security-audit.sh"
  echo
  sh "$MODDIR/core/feature-engine.sh"
} > "$MODDIR/logs/manual-report.txt" 2>&1
echo "RealUI diagnostic report saved to $MODDIR/logs/manual-report.txt"

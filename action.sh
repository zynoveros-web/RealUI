#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
{
  echo "REALUI 0.2.0 DIAGNOSTIC REPORT"
  date
  echo
  sh "$MODDIR/core/device-detect.sh"
  echo
  sh "$MODDIR/core/capabilities.sh"
  echo
  echo "=== Feature states ==="
  sh "$MODDIR/core/feature-engine.sh"
} > "$MODDIR/logs/manual-report.txt" 2>&1
echo "RealUI diagnostic report saved to $MODDIR/logs/manual-report.txt"

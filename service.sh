#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/logs"
(
  sleep 20
  sh "$MODDIR/core/device-detect.sh" > "$MODDIR/logs/device-report.txt" 2>&1
  sh "$MODDIR/core/capabilities.sh" > "$MODDIR/logs/capability-report.txt" 2>&1
  sh "$MODDIR/core/live-monitor.sh" > "$MODDIR/logs/live-monitor.txt" 2>&1
  sh "$MODDIR/core/security-audit.sh" > "$MODDIR/logs/security-report.txt" 2>&1
  sh "$MODDIR/core/feature-engine.sh" > "$MODDIR/logs/feature-status.txt" 2>&1
  date '+%Y-%m-%d %H:%M:%S' > "$MODDIR/logs/last-service-run.txt"
) &

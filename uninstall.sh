#!/system/bin/sh
# No persistent system settings are changed by this foundation release.
MODDIR=${0%/*}
rm -f "$MODDIR/logs/last-service-run.txt"

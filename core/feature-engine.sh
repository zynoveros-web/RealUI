#!/system/bin/sh
MODDIR=${MODDIR:-${0%/*}/..}
CONFIG="$MODDIR/config/defaults.conf"
[ -f "$CONFIG" ] || { echo "ERROR=config-missing"; exit 1; }
read_flag() {
  key="$1"; default="$2"
  value="$(sed -n "s/^$key=//p" "$CONFIG" | tail -n 1)"
  case "$value" in true|false) printf '%s' "$value" ;; *) printf '%s' "$default" ;; esac
}
boot_flag="$(read_flag REALUI_BOOT_ENABLED true)"
if [ "$boot_flag" = true ] && [ -s "$MODDIR/system/media/bootanimation.zip" ]; then echo "BOOT=package-ready"; else echo "BOOT=disabled-or-missing"; fi
echo "DEVICE_INTELLIGENCE=available"
echo "LIVE_MONITOR=read-only"
echo "SECURITY=read-only-diagnostics"
echo "VISUALS=not-implemented"
echo "BOOST=not-implemented"
echo "BATTERY=not-implemented"
echo "NETWORK=not-implemented"
echo "SYSTEM=not-implemented"

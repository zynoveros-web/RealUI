#!/system/bin/sh
MODDIR=${MODDIR:-${0%/*}/..}
CONFIG="$MODDIR/config/defaults.conf"
[ -f "$CONFIG" ] || { echo "ERROR=config-missing"; exit 1; }
read_flag() {
  key="$1"; default="$2"
  value="$(sed -n "s/^$key=//p" "$CONFIG" | tail -n 1)"
  case "$value" in true|false) printf '%s' "$value" ;; *) printf '%s' "$default" ;; esac
}
boot_flag="$(read_flag REALUI_BOOT_ENABLED false)"
if [ "$boot_flag" = true ] && [ -s "$MODDIR/system/media/bootanimation.zip" ]; then
  echo "BOOT=installed-systemless"
else
  echo "BOOT=disabled-or-missing"
fi
for pair in \
  "VISUALS:REALUI_VISUALS_ENABLED:false" \
  "BOOST:REALUI_BOOST_ENABLED:false" \
  "BATTERY:REALUI_BATTERY_ENABLED:false" \
  "NETWORK:REALUI_NETWORK_ENABLED:false" \
  "SECURITY:REALUI_SECURITY_ENABLED:true" \
  "SYSTEM:REALUI_SYSTEM_ENABLED:false"
do
  name="${pair%%:*}"; rest="${pair#*:}"; key="${rest%%:*}"; default="${rest##*:}"
  value="$(read_flag "$key" "$default")"
  case "$name" in
    SECURITY) state="diagnostics-only" ;;
    *) [ "$value" = true ] && state="enabled-but-no-handler" || state="not-implemented" ;;
  esac
  echo "$name=$state"
done

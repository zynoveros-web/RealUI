#!/system/bin/sh
MODDIR=${MODDIR:-${0%/*}/..}
CONFIG="$MODDIR/config/defaults.conf"
[ -f "$CONFIG" ] || { echo "ERROR=config-missing"; exit 1; }
# Parse only known boolean keys; never source the config as shell code.
read_flag() {
  key="$1"; default="$2"
  value="$(sed -n "s/^$key=//p" "$CONFIG" | tail -n 1)"
  case "$value" in true|false) printf '%s' "$value" ;; *) printf '%s' "$default" ;; esac
}
for pair in \
  "BOOT:REALUI_BOOT_ENABLED:false" \
  "VISUALS:REALUI_VISUALS_ENABLED:false" \
  "BOOST:REALUI_BOOST_ENABLED:false" \
  "BATTERY:REALUI_BATTERY_ENABLED:false" \
  "NETWORK:REALUI_NETWORK_ENABLED:false" \
  "SECURITY:REALUI_SECURITY_ENABLED:true" \
  "SYSTEM:REALUI_SYSTEM_ENABLED:false"
do
  name="${pair%%:*}"; rest="${pair#*:}"; key="${rest%%:*}"; default="${rest##*:}"
  value="$(read_flag "$key" "$default")"
  # Planned feature modules remain unavailable until a device-specific implementation exists.
  case "$name" in
    SECURITY) state="diagnostics-only" ;;
    *) [ "$value" = true ] && state="enabled-but-no-handler" || state="disabled" ;;
  esac
  echo "$name=$state"
done

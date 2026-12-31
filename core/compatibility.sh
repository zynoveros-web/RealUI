#!/system/bin/sh
BRAND="$(getprop ro.product.brand 2>/dev/null | tr '[:upper:]' '[:lower:]')"
MANUFACTURER="$(getprop ro.product.manufacturer 2>/dev/null | tr '[:upper:]' '[:lower:]')"
case "$BRAND:$MANUFACTURER" in
  *realme*|*:realme*) echo "DEVICE_FAMILY=realme"; exit 0 ;;
  *) echo "DEVICE_FAMILY=unknown"; exit 1 ;;
esac

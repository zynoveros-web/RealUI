#!/system/bin/sh
ui_print " "
ui_print "  REALUI 1.1.0"
ui_print "  Your Realme. Your rules."
ui_print " "
if [ ! -s "$MODPATH/system/media/bootanimation.zip" ]; then
  abort "! RealUI boot animation is missing from this package."
fi
if command -v set_perm >/dev/null 2>&1; then
  set_perm "$MODPATH/system/media/bootanimation.zip" 0 0 0644
fi
ui_print "- Boot animation archive found and verified by CI."
ui_print "- Systemless overlay target: /system/media/bootanimation.zip."
ui_print "- Firmware-specific playback is not yet confirmed on every device."
ui_print "- Disable or uninstall RealUI in KernelSU Manager to roll back."
ui_print " "

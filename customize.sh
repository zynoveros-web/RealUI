#!/system/bin/sh
ui_print " "
ui_print "  REALUI 0.3.0"
ui_print "  Your Realme. Your rules."
ui_print " "
if [ ! -f "$MODPATH/system/media/bootanimation.zip" ]; then
  abort "! RealUI boot animation is missing from this package."
fi
if command -v set_perm >/dev/null 2>&1; then
  set_perm "$MODPATH/system/media/bootanimation.zip" 0 0 0644
fi
ui_print "- Boot animation package found."
ui_print "- Installed as a systemless overlay at /system/media/bootanimation.zip."
ui_print "- Original system files are not overwritten."
ui_print "- Remove RealUI in KernelSU Manager to revert the overlay."
ui_print " "

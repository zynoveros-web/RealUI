#!/system/bin/sh
ui_print " "
ui_print "  RealUI by OverStudio"
ui_print "  Redefine your Realme."
ui_print " "
if [ "$KSU" != "true" ]; then
  ui_print "! KernelSU environment was not detected."
  ui_print "! Please install with KernelSU Manager."
fi
ui_print "- Installing safe RealUI foundation..."
ui_print "- No system partitions will be modified."
ui_print "- Device-specific tweaks remain disabled until validated."

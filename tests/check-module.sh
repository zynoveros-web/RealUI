#!/bin/sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
grep -q '^id=realui$' "$ROOT/module.prop"
grep -q '^version=0.3.0$' "$ROOT/module.prop"
grep -q '^versionCode=3$' "$ROOT/module.prop"
for file in service.sh action.sh boot-completed.sh core/device-detect.sh core/capabilities.sh core/feature-engine.sh core/recovery.sh customize.sh uninstall.sh; do
  test -f "$ROOT/$file"
  sh -n "$ROOT/$file"
done
test -f "$ROOT/webroot/index.html"
test -f "$ROOT/config/defaults.conf"
grep -q '^REALUI_BOOT_ENABLED=true$' "$ROOT/config/defaults.conf"
test -f "$ROOT/tools/build-bootanimation.sh"
echo "RealUI 0.3.0 source checks passed."

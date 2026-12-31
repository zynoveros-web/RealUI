#!/bin/sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
grep -q '^id=realui$' "$ROOT/module.prop"
grep -q '^version=0.2.0$' "$ROOT/module.prop"
grep -q '^versionCode=2$' "$ROOT/module.prop"
for file in service.sh action.sh boot-completed.sh core/device-detect.sh core/capabilities.sh core/feature-engine.sh core/recovery.sh; do
  test -f "$ROOT/$file"
  sh -n "$ROOT/$file"
done
test -f "$ROOT/webroot/index.html"
test -f "$ROOT/config/defaults.conf"
grep -q '^REALUI_BOOST_ENABLED=false$' "$ROOT/config/defaults.conf"
echo "RealUI 0.2.0 static module checks passed."

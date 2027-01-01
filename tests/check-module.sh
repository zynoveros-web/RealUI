#!/bin/sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
grep -q '^id=realui$' "$ROOT/module.prop"
grep -q '^version=1.1.0$' "$ROOT/module.prop"
grep -q '^versionCode=11$' "$ROOT/module.prop"
for file in service.sh action.sh boot-completed.sh core/device-detect.sh core/capabilities.sh core/live-monitor.sh core/security-audit.sh core/feature-engine.sh core/recovery.sh customize.sh uninstall.sh; do
  test -f "$ROOT/$file"
  sh -n "$ROOT/$file"
done
test -f "$ROOT/webroot/index.html"
test -f "$ROOT/config/defaults.conf"
grep -q '^REALUI_BOOT_ENABLED=true$' "$ROOT/config/defaults.conf"
test -s "$ROOT/system/media/bootanimation.zip"
unzip -t "$ROOT/system/media/bootanimation.zip" >/dev/null
expected=0
while IFS= read -r entry; do
  case "$entry" in
    desc.txt) continue ;;
    part0/*.png)
      wanted="part0/$(printf '%05d' "$expected").png"
      [ "$entry" = "$wanted" ] || { echo "Unexpected boot frame order: $entry (expected $wanted)" >&2; exit 1; }
      expected=$((expected + 1)) ;;
    *) echo "Unexpected boot animation entry: $entry" >&2; exit 1 ;;
  esac
done <<EOF
$(zipinfo -1 "$ROOT/system/media/bootanimation.zip")
EOF
[ "$expected" -eq 24 ] || { echo "Expected 24 boot frames, found $expected" >&2; exit 1; }\nunzip -p "$ROOT/system/media/bootanimation.zip" desc.txt | grep -qx "480 960 30"
unzip -p "$ROOT/system/media/bootanimation.zip" desc.txt | grep -q "^480 960 30$"\necho "RealUI 1.1.0 source checks passed."

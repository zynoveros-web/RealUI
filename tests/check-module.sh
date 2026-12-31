#!/bin/sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
grep -q '^id=realui$' "$ROOT/module.prop"
grep -Eq '^versionCode=[0-9]+$' "$ROOT/module.prop"
test -f "$ROOT/webroot/index.html"
test -f "$ROOT/service.sh"
echo "RealUI static module checks passed."

#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
command -v convert >/dev/null 2>&1 || { echo "ImageMagick (convert) is required" >&2; exit 1; }
WORK="$ROOT/.bootanimation-build"
OUT="$ROOT/system/media/bootanimation.zip"
rm -rf "$WORK"
mkdir -p "$WORK/part0" "$(dirname "$OUT")"
# 24-frame monochrome pulse. The archive uses Android's standard bootanimation format.
for i in $(seq 0 23); do
  if [ "$i" -lt 12 ]; then v=$((110 + i * 12)); else v=$((242 - (i - 12) * 12)); fi
  [ "$v" -gt 255 ] && v=255
  [ "$v" -lt 90 ] && v=90
  convert -size 480x960 xc:'#050608' \
    -fill "rgb($v,$v,$v)" -font DejaVu-Sans-Bold -pointsize 150 \
    -gravity center -annotate +0-55 "R" \
    -fill '#AEB4BD' -font DejaVu-Sans -pointsize 30 \
    -gravity center -annotate +0+95 "REALUI" \
    "$WORK/part0/$(printf '%05d' "$i").png"
done
printf '480 960 30\np 1 0 part0\n' > "$WORK/desc.txt"
rm -f "$OUT"
(cd "$WORK" && zip -0 -q "$OUT" desc.txt part0/*.png)
unzip -t "$OUT" >/dev/null
rm -rf "$WORK"
echo "Created and verified $OUT"

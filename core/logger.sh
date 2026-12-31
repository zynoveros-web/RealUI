#!/system/bin/sh
MODDIR=${MODDIR:-${0%/*}/..}
REALUI_LOG_DIR="$MODDIR/logs"
mkdir -p "$REALUI_LOG_DIR"
realui_log() {
  printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >> "$REALUI_LOG_DIR/realui.log"
}

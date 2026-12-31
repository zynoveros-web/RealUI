#!/system/bin/sh
MODDIR=${MODDIR:-${0%/*}/..}
CONFIG="$MODDIR/config/defaults.conf"
BACKUP_DIR="$MODDIR/backups"
BACKUP="$BACKUP_DIR/defaults.conf.backup"
usage() { echo "Usage: recovery.sh backup|restore|reset"; }
[ -f "$CONFIG" ] || { echo "ERROR: config file missing"; exit 1; }
case "${1:-}" in
  backup)
    mkdir -p "$BACKUP_DIR" || exit 1
    cp "$CONFIG" "$BACKUP" || exit 1
    echo "Saved RealUI configuration backup: $BACKUP"
    ;;
  restore)
    [ -f "$BACKUP" ] || { echo "ERROR: no configuration backup exists"; exit 1; }
    cp "$BACKUP" "$CONFIG" || exit 1
    echo "Restored RealUI configuration backup."
    ;;
  reset)
    mkdir -p "$BACKUP_DIR" || exit 1
    cp "$CONFIG" "$BACKUP" || exit 1
    cat > "$CONFIG" <<'EOF'
# Safe defaults. Modifying features remain disabled until implemented and validated.
REALUI_BOOT_ENABLED=false
REALUI_VISUALS_ENABLED=false
REALUI_BOOST_ENABLED=false
REALUI_BATTERY_ENABLED=false
REALUI_NETWORK_ENABLED=false
REALUI_SECURITY_ENABLED=true
REALUI_SYSTEM_ENABLED=false
EOF
    echo "Reset RealUI configuration to safe defaults. Previous config backed up."
    ;;
  *) usage; exit 2 ;;
esac

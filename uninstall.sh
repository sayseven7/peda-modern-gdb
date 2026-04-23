#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/tools/peda-modern-gdb"
GDBINIT="${HOME}/.gdbinit"
BACKUP="${HOME}/.gdbinit.peda-modern-gdb.bak"

rm -rf "$TARGET_DIR"
if [[ -f "$BACKUP" ]]; then
    cp "$BACKUP" "$GDBINIT"
    echo "Restored: $GDBINIT"
else
    sed -i '/peda-modern-gdb/d;/source .*peda.py/d' "$GDBINIT" 2>/dev/null || true
    echo "Cleaned: $GDBINIT"
fi

echo "Removed: $TARGET_DIR"

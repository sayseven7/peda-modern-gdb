#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/tools/peda-modern-gdb"
GDBINIT="${HOME}/.gdbinit"
BACKUP="${HOME}/.gdbinit.peda-modern-gdb.bak"

mkdir -p "$(dirname "$TARGET_DIR")"
rm -rf "$TARGET_DIR"
cp -r "$PROJECT_DIR/peda" "$TARGET_DIR"
find "$TARGET_DIR" -name '__pycache__' -type d -exec rm -rf {} + 2>/dev/null || true
find "$TARGET_DIR" -name '*.pyc' -delete 2>/dev/null || true

if [[ -f "$GDBINIT" ]]; then
    cp "$GDBINIT" "$BACKUP"
    grep -v 'peda-modern-gdb' "$GDBINIT" | grep -v 'source .*peda.py' > "${GDBINIT}.tmp" || true
    mv "${GDBINIT}.tmp" "$GDBINIT"
else
    : > "$GDBINIT"
fi

cat > "$GDBINIT" <<EOF
set auto-load safe-path /
source ${TARGET_DIR}/peda.py
EOF

echo "Installed to: $TARGET_DIR"
echo "Updated: $GDBINIT"
echo "Backup: $BACKUP"
echo "Open with: gdb -q"

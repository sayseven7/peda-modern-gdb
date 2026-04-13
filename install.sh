#!/usr/bin/env bash
# Author: Lucas Morais (SaySeven / @sayseven7)
# Project: PEDA Python3 Ready for Modern GDB

set -euo pipefail
PREFIX="${1:-$HOME/tools/peda-python3-ready}"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$(dirname "$PREFIX")"
rm -rf "$PREFIX"
cp -a "$SRC_DIR" "$PREFIX"
# ensure no stale caches
find "$PREFIX" -name '__pycache__' -type d -exec rm -rf {} +
GDBINIT="$HOME/.gdbinit"
BACKUP="$HOME/.gdbinit.bak.peda.$(date +%Y%m%d%H%M%S)"
if [ -f "$GDBINIT" ]; then
  cp "$GDBINIT" "$BACKUP"
  grep -v 'peda\.py' "$GDBINIT" > "$GDBINIT.tmp" || true
  mv "$GDBINIT.tmp" "$GDBINIT"
fi
{
  echo "source $PREFIX/peda.py"
} >> "$GDBINIT"
echo "Installed to: $PREFIX"
echo "Updated: $GDBINIT"
echo "Open with: gdb -q"

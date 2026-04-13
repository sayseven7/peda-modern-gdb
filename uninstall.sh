#!/usr/bin/env bash
# Author: Lucas Morais (SaySeven / @sayseven7)
# Project: PEDA Python3 Ready for Modern GDB

set -euo pipefail
PREFIX="${1:-$HOME/tools/peda-python3-ready}"
GDBINIT="$HOME/.gdbinit"
if [ -f "$GDBINIT" ]; then
  grep -v "$PREFIX/peda.py" "$GDBINIT" > "$GDBINIT.tmp" || true
  mv "$GDBINIT.tmp" "$GDBINIT"
fi
rm -rf "$PREFIX"
echo "Removed: $PREFIX"
echo "Cleaned: $GDBINIT"

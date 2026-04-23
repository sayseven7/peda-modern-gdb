# PEDA Python 3 build for GDB

This package is based on `longld/peda` and was prepared for Python 3 based GDB builds.

## What changed

- Added an explicit `import gdb` in `peda.py`.
- Verified that the codebase compiles with Python 3 (`py_compile`) using the bundled `lib/` files.
- Kept the original structure so it can still be loaded with `source /path/to/peda.py`.

## Install

```bash
mkdir -p ~/tools
cp -r peda ~/tools/peda-py3
printf 'source ~/tools/peda-py3/peda.py\n' >> ~/.gdbinit
```

Then open GDB:

```bash
gdb -q
```

## Fedora notes

If GDB blocks auto-loading, add a safe path:

```gdb
set auto-load safe-path /
```

or add this to `~/.gdbinit` before the `source` line.

## Quick test

Inside GDB, run:

```gdb
peda help
vmmap
checksec
```

## Caveat

The upstream repository still has a number of Python 3.11/3.13 related warning reports open, mostly `SyntaxWarning: invalid escape sequence`. Those warnings do not necessarily prevent loading, but they are still present upstream.

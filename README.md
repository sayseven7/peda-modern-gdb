# PEDA Modern GDB

Patched PEDA for modern Python 3 and current GDB environments.

## What is fixed

- removed runtime dependency on `six`
- cleaned Python 3.14 escape warnings
- updated deprecated GDB logging commands
- tested workflow for Fedora and Ubuntu-style environments
- installation script that updates `~/.gdbinit`

## Install

```bash
chmod +x install.sh
./install.sh
```

Then run:

```bash
gdb -q
```

Expected prompt:

```text
gdb-peda$
```

## Uninstall

```bash
chmod +x uninstall.sh
./uninstall.sh
```

## Notes

This package keeps the original upstream project structure while applying compatibility patches for modern Python/GDB setups.

## Credits

Original upstream project: https://github.com/longld/peda

Compatibility patches, packaging and maintenance for modern Python/GDB environments:
Lucas Morais (SaySeven / @sayseven7)

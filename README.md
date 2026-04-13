# PEDA Python3 Ready for Modern GDB

A patched version of PEDA for modern GDB + Python 3.14 environments.

## Maintainer

Original upstream project: https://github.com/longld/peda

Compatibility patches, packaging and modern Python/GDB adjustments:
Lucas Morais (SaySeven / @sayseven7)

## Features

* Python 3 compatibility
* six.py conflict fixed
* regex warnings cleaned for modern Python
* ready-to-install scripts
* tested on Fedora with modern GDB

## Tested Environment

* Fedora Linux
* GDB modern versions
* Python 3.14
* x86_64

## Install

```bash
git clone https://github.com/sayseven7/peda-python3-ready.git
cd peda-python3-ready
chmod +x install.sh
./install.sh
```

## Usage

```bash
gdb -q
```

Expected prompt:

```bash
gdb-peda$
```

## Test

```bash
gcc -g -fno-stack-protector -z execstack -no-pie test_peda.c -o test_peda
gdb -q ./test_peda
```

Inside GDB:

```gdb
checksec
break hello
run AAAA
context
vmmap
```

## Scripts

* install.sh authored and adapted by Lucas Morais (SaySeven)
* uninstall.sh authored and adapted by Lucas Morais (SaySeven)

## Notes

This project adapts the original PEDA for current Python/GDB environments while preserving the original debugging workflow.

## License

Original PEDA project license applies to upstream code.

# PEDA Modern GDB

Modern compatibility patch for PEDA focused on current Python and GDB environments.

This project adapts the original PEDA to work correctly on modern distributions such as Fedora and Ubuntu, fixing compatibility issues related to Python 3, deprecated behavior and runtime dependencies.

---

## Objective

This project was created to restore full usability of PEDA in modern environments, preserving the original debugging workflow while resolving compatibility issues.

Covered adjustments include:

* Python 3 compatibility
* six dependency fixes
* regex compatibility adjustments
* modern GDB runtime behavior
* cleaner execution on recent distributions

---

## Repository Structure

```text
peda-modern-gdb/
├── peda/
├── install.sh
├── uninstall.sh
├── screenshots/
├── README.md
└── LICENSE
```

---

## Tested Environment

* Fedora Linux
* Ubuntu Linux
* Python 3.14
* Modern GDB versions

---

## Features

### Context View

Registers, code, stack and disassembly integrated in a single debugging view.

![Context](screenshots/context.png)

---

### Memory Map

Loaded memory regions visualization.

![vmmap](screenshots/vmmap.png)

---

### Security Checks

Binary protection inspection.

![checksec](screenshots/checksec.png)

---

## Installation

```bash
git clone https://github.com/sayseven7/peda-modern-gdb.git
cd peda-modern-gdb
chmod +x install.sh
./install.sh
```

---

## Usage

```bash
gdb -q
```

Expected prompt:

```text
gdb-peda$
```

---

## Notes

Original upstream project:
https://github.com/longld/peda

Compatibility patches, packaging and maintenance for modern Python/GDB environments:
Lucas Morais (SaySeven / @sayseven7)

---

## Author

**Lucas Morais (SaySeven / @sayseven7)**

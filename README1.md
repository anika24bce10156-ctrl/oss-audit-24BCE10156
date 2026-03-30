# OSS Audit — Python
### Open Source Software Capstone Project | VITyarthi

---

| Field | Detail |
|---|---|
| **Student Name** | Anika Gupta |
| **Registration Number** | 24BCE10156 |
| **Chosen Software** | Python (PSF License) |
| **Course** | Open Source Software — Units 1–5 |

---

## About This Project

This repository contains five shell scripts written as part of the Open Source Audit capstone project. Each script demonstrates practical Linux and Bash scripting skills tied to a specific unit of the OSS course. The chosen subject for audit is **Python** — one of the most widely used open-source programming languages in the world, governed by the Python Software Foundation (PSF) under a permissive open-source license.

---

## Scripts Overview

| Script | File | Description |
|--------|------|-------------|
| 1 | `script1_system_identity.sh` | Displays a system welcome screen with kernel version, distro, user, uptime, and OS license information |
| 2 | `script2_package_inspector.sh` | Checks if Python is installed, shows version and license info, and uses a `case` statement for philosophy notes |
| 3 | `script3_disk_permission_auditor.sh` | Loops through system and Python-specific directories, reporting permissions, ownership, and disk usage |
| 4 | `script4_log_analyzer.sh` | Reads a log file line by line, counts keyword matches, and displays the last 5 matching lines |
| 5 | `script5_manifesto_generator.sh` | Interactively generates a personalised open source philosophy statement and saves it to a `.txt` file |

---

## Prerequisites

All scripts require a Linux system (tested on Ubuntu 22.04 / Fedora 38). No additional packages are needed beyond a standard Bash shell and coreutils.

- **Bash** version 4.0 or higher
- **coreutils** (pre-installed on all major Linux distros)
- `rpm` or `dpkg` — for Script 2 (depends on your distro)
- `python3` — installed for Script 2 to show real output

---

## How to Run

### Step 1 — Clone the repository
```bash
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]
```

### Step 2 — Make all scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run each script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```
No arguments needed. Displays system info and license details.

---

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```
No arguments needed. Auto-detects your package manager (rpm or dpkg) and checks for Python.

---

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_permission_auditor.sh
```
No arguments needed. May prompt for sudo password for some directory sizes. Run with sudo for full output:
```bash
sudo ./script3_disk_permission_auditor.sh
```

---

**Script 4 — Log File Analyzer**
```bash
# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# Search for a custom keyword
./script4_log_analyzer.sh /var/log/syslog python

# On RHEL/Fedora systems
./script4_log_analyzer.sh /var/log/messages error
```
Arguments: `<logfile_path>` (required), `[keyword]` (optional, default: `error`)

---

**Script 5 — Open Source Manifesto Generator**
```bash
./script5_manifesto_generator.sh
```
Interactive — the script will ask you three questions and generate a `.txt` file named `manifesto_<yourusername>.txt`.

---

## Shell Concepts Demonstrated

| Concept | Scripts |
|---------|---------|
| Variables and command substitution `$()` | 1, 2, 3, 4, 5 |
| `if-then-else` conditional logic | 2, 3, 4, 5 |
| `case` statement | 2 |
| `for` loop with arrays | 3 |
| `while-read` loop for file processing | 4 |
| Do-while style retry loop | 4 |
| Command-line arguments (`$1`, `$2`) | 4 |
| `read` for interactive user input | 5 |
| String concatenation | 5 |
| Writing to files with `>` and `>>` | 5 |
| `date` command formatting | 1, 5 |
| Pipe with `grep`, `awk`, `cut` | 2, 3, 4 |
| Alias concept (demonstrated via function) | 5 |

---

## Repository Structure

```
oss-audit-[rollnumber]/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_permission_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## Academic Integrity

All scripts in this repository are written as original work for the VITyarthi OSS capstone. Code is commented thoroughly and can be explained line-by-line. Any student who submits this work must understand every line of it before doing so.

---

*Python Software Foundation License — Python is free and open source. So is this project.*

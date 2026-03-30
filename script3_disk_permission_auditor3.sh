#!/bin/bash
# =============================================================================
# Script 3: Disk and Permission Auditor
# Author: Anika Gupta
#Registration Number: 24BCE10156
# Course: Open Source Software 
# Chosen Software: Python
# Description: Loops through key system directories and reports permissions,
#              ownership, and disk usage. Also audits Python's own config
#              directories to show where it lives on a Linux system.
#              Demonstrates: for loop, if conditions, du, ls -ld, awk, cut.
# =============================================================================

# --- List of important system directories to audit ---
# These are standard Linux FHS (Filesystem Hierarchy Standard) locations
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib" "/usr/share")

# --- Python-specific directories to check ---
# These are the typical locations Python installs to on Linux
PYTHON_DIRS=(
    "/usr/bin/python3"          # Main Python executable
    "/usr/lib/python3"          # Python standard library (may vary by version)
    "/usr/lib64/python3"        # 64-bit library path (RPM systems)
    "/etc/python3"              # Python config (if present)
    "/usr/share/doc/python3"    # Python documentation
)

# --- Display Header ---
echo "============================================================"
echo "        Disk and Permission Auditor"
echo "        OSS Audit — Python"
echo "============================================================"
echo ""

# =====================================================================
# PART 1: System Directory Audit
# Uses a for loop to iterate through each directory in the DIRS array
# =====================================================================
echo "  PART 1: System Directory Audit"
echo "------------------------------------------------------------"
printf "  %-20s %-18s %-10s %-10s\n" "Directory" "Permissions/Owner" "Group" "Size"
echo "  ------------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    # Check if the directory actually exists before trying to inspect it
    if [ -d "$DIR" ]; then
        # ls -ld: list directory info without entering it
        # awk: extract fields — $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # du -sh: disk usage in human-readable format; 2>/dev/null suppresses
        # permission errors for directories we can't fully read
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        # printf for aligned column output
        printf "  %-20s %-10s %-8s %-8s %-8s\n" "$DIR" "$PERMS" "$OWNER" "$GROUP" "$SIZE"
    else
        # Directory does not exist on this particular system
        printf "  %-20s [does not exist on this system]\n" "$DIR"
    fi
done

echo ""

# =====================================================================
# PART 2: Python-Specific Directory & File Audit
# Checks where Python lives on this Linux system — key for Part B
# of the OSS audit report (Linux Footprint section)
# =====================================================================
echo "------------------------------------------------------------"
echo "  PART 2: Python Installation Footprint"
echo "------------------------------------------------------------"
echo ""

for PDIR in "${PYTHON_DIRS[@]}"; do
    if [ -e "$PDIR" ]; then
        # -e checks for existence (works for files AND directories)
        PERMS=$(ls -ld "$PDIR" | awk '{print $1}')
        OWNER=$(ls -ld "$PDIR" | awk '{print $3}')
        GROUP=$(ls -ld "$PDIR" | awk '{print $4}')
        echo "  [FOUND]    $PDIR"
        echo "             Permissions : $PERMS"
        echo "             Owner/Group : $OWNER / $GROUP"
        # Only report size for directories, not individual files
        if [ -d "$PDIR" ]; then
            SIZE=$(du -sh "$PDIR" 2>/dev/null | cut -f1)
            echo "             Size        : $SIZE"
        fi
        echo ""
    else
        echo "  [MISSING]  $PDIR — not found on this system"
        echo ""
    fi
done

# --- Also try to find the versioned Python library path dynamically ---
# This handles cases like /usr/lib/python3.11 or /usr/lib/python3.12
echo "------------------------------------------------------------"
echo "  PART 3: Versioned Python Library Path"
echo "------------------------------------------------------------"
echo ""

# Use find to locate any python3.x directories under /usr/lib
VERSIONED_PATHS=$(find /usr/lib /usr/lib64 -maxdepth 1 -name "python3*" -type d 2>/dev/null)

if [ -n "$VERSIONED_PATHS" ]; then
    # Loop through each versioned path found
    while IFS= read -r VPATH; do
        SIZE=$(du -sh "$VPATH" 2>/dev/null | cut -f1)
        PERMS=$(ls -ld "$VPATH" | awk '{print $1}')
        echo "  [FOUND] $VPATH"
        echo "          Permissions : $PERMS | Size : $SIZE"
        echo ""
    done <<< "$VERSIONED_PATHS"
else
    echo "  No versioned Python library directories found under /usr/lib."
fi

echo "============================================================"
echo "  End of Disk and Permission Auditor"
echo "============================================================"

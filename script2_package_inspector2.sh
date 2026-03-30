#!/bin/bash
# =============================================================================
# Script 2: FOSS Package Inspector
# Author: Anika Gupta 
#Registration Number: 24BCE10156
# Course: Open Source Software 
# Chosen Software: Python
# Description: Checks if a FOSS package is installed, retrieves its version
#              and license info, and prints a philosophy note using a case
#              statement. Demonstrates: if-then-else, case, pipes, grep.
# =============================================================================

# --- Target package to inspect (Python is our chosen software) ---
PACKAGE="python3"   # Package name as it appears in the package manager

# --- Detect which package manager is available ---
# Try rpm first (RHEL/CentOS/Fedora), then fall back to dpkg (Debian/Ubuntu)
if command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
elif command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
else
    # If neither is found, exit with an informative error
    echo "ERROR: No supported package manager (rpm/dpkg) found on this system."
    exit 1
fi

echo "============================================================"
echo "        FOSS Package Inspector — $PACKAGE"
echo "============================================================"
echo "  Package Manager : $PKG_MANAGER"
echo "------------------------------------------------------------"
echo ""

# --- Check if the package is installed and display its info ---
if [ "$PKG_MANAGER" = "rpm" ]; then
    # --- RPM-based system check ---
    if rpm -q $PACKAGE &>/dev/null; then
        echo "  [INSTALLED] $PACKAGE is present on this system."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        # Use grep with -E (extended regex) to pull key fields from rpm -qi output
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary|URL'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed via RPM."
        echo "  Try installing it with: sudo dnf install python3"
    fi

elif [ "$PKG_MANAGER" = "dpkg" ]; then
    # --- DEB-based system check ---
    if dpkg -l $PACKAGE 2>/dev/null | grep -q "^ii"; then
        echo "  [INSTALLED] $PACKAGE is present on this system."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        # dpkg -s gives full details; grep filters the important fields
        dpkg -s $PACKAGE | grep -E 'Version|Section|Maintainer|Homepage'
        echo ""
        # Also try to get the Python version directly from the binary
        PYTHON_VERSION=$(python3 --version 2>&1)
        echo "  Runtime Version : $PYTHON_VERSION"
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed via dpkg."
        echo "  Try installing it with: sudo apt install python3"
    fi
fi

echo ""
echo "------------------------------------------------------------"
echo "  PHILOSOPHY NOTE (via case statement)"
echo "------------------------------------------------------------"
echo ""

# --- Case statement: prints a philosophy note based on the package name ---
# This demonstrates the 'case' construct in Bash scripting
case $PACKAGE in
    python3 | python)
        # Our chosen software — Python
        echo "  Python: Born from community consensus, Python's design"
        echo "  is guided by the Zen of Python — a philosophy that"
        echo "  'Beautiful is better than ugly' and 'Simple is better"
        echo "  than complex.' No single company owns Python; the PSF"
        echo "  ensures it stays free for everyone, forever."
        ;;
    httpd | apache2)
        # Apache HTTP Server
        echo "  Apache: the web server that helped build the open internet."
        echo "  It proved that collaborative, distributed development"
        echo "  could outperform any corporate software team."
        ;;
    git)
        # Git version control
        echo "  Git: Linus Torvalds built it in two weeks when proprietary"
        echo "  tools failed the Linux kernel project. Open source built"
        echo "  the tool that now manages nearly all open source code."
        ;;
    mysql | mariadb)
        # MySQL / MariaDB database
        echo "  MySQL: A dual-license story — open source at heart, yet"
        echo "  also sold commercially. When Oracle acquired it, the"
        echo "  community forked it into MariaDB — freedom in action."
        ;;
    firefox)
        # Mozilla Firefox browser
        echo "  Firefox: A nonprofit's answer to browser monopoly."
        echo "  Mozilla chose openness over profit to keep the web"
        echo "  a place where no single company controls your view of it."
        ;;
    vlc)
        # VLC media player
        echo "  VLC: Built by students in Paris who just wanted to stream"
        echo "  video over their university network. Today it plays"
        echo "  virtually every format — and still costs nothing."
        ;;
    *)
        # Catch-all for any other package
        echo "  $PACKAGE: Every open-source tool carries a story of"
        echo "  someone choosing to share rather than to lock away."
        echo "  Look up its origin — the story is always worth knowing."
        ;;
esac

echo ""
echo "============================================================"
echo "  End of FOSS Package Inspector"
echo "============================================================"

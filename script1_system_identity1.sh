#!/bin/bash
# =============================================================================
# Script 1: System Identity Report
# Author: Anika Gupta
#Registration Number:24BCE10156
# Course: Open Source Software 
# Chosen Software: Python
# Description: Displays a welcome screen with key Linux system information
#              and notes the open-source license covering the OS.
# =============================================================================

# --- Student Info Variables ---
STUDENT_NAME="ANIKA GUPTA"           # Replace with your actual name
REG_NUMBER="24BCE10156"       # Replace with your registration number
SOFTWARE_CHOICE="Python"             # Chosen OSS project

# --- Gather System Information using command substitution $() ---
KERNEL=$(uname -r)                   # Current kernel version
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')
                                     # Linux distribution name
USER_NAME=$(whoami)                  # Currently logged-in user
HOME_DIR=$HOME                       # Home directory of current user
UPTIME=$(uptime -p)                  # Human-readable system uptime
CURRENT_DATE=$(date '+%A, %d %B %Y') # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S')     # Current time in HH:MM:SS
OS_LICENSE="GPL v2 (GNU General Public License version 2)"
                                     # License covering the Linux OS/kernel

# --- Display Header ---
echo "============================================================"
echo "        Open Source Audit — System Identity Report         "
echo "============================================================"
echo ""

# --- Student Information Section ---
echo "  Student  : $STUDENT_NAME"
echo "  Reg No.  : $REG_NUMBER"
echo "  Project  : OSS Audit — $SOFTWARE_CHOICE"
echo ""
echo "------------------------------------------------------------"

# --- System Information Section ---
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo ""

# --- Uptime and Date/Time Section ---
echo "------------------------------------------------------------"
echo "  TIME & UPTIME"
echo "------------------------------------------------------------"
echo "  Uptime  : $UPTIME"
echo "  Date    : $CURRENT_DATE"
echo "  Time    : $CURRENT_TIME"
echo ""

# --- OS License Information Section ---
echo "------------------------------------------------------------"
echo "  OPEN SOURCE LICENSE"
echo "------------------------------------------------------------"
echo "  The Linux operating system kernel is covered under:"
echo "  $OS_LICENSE"
echo ""
echo "  This means you are free to: run, study, modify, and"
echo "  redistribute the OS — but modified versions must also"
echo "  remain open source under the same GPL v2 license."
echo ""
echo "  Python (your audit subject) is licensed under the"
echo "  PSF License (Python Software Foundation License) —"
echo "  a permissive license compatible with both open and"
echo "  proprietary use."
echo ""
echo "============================================================"
echo "  End of System Identity Report"
echo "============================================================"

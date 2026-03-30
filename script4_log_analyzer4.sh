#!/bin/bash
# =============================================================================
# Script 4: Log File Analyzer
# Author: Anika Gupta 
# Registration Number: 24BCE10156
# Course: Open Source Software 
#Chosen Software: Python
# Description: Reads a log file line by line, counts occurrences of a keyword,
#              displays matching lines, and retries if the file is empty.
#              Demonstrates: while-read loop, if-then, counter variables,
#              command-line arguments ($1, $2), do-while style retry logic.
#
# Usage:
#   ./script4_log_analyzer.sh <logfile> [keyword]
#
# Examples:
#   ./script4_log_analyzer.sh /var/log/syslog error
#   ./script4_log_analyzer.sh /var/log/messages WARNING
#   ./script4_log_analyzer.sh /var/log/dnf.log python
# =============================================================================

# --- Command-line arguments ---
LOGFILE=$1                  # First argument: path to the log file
KEYWORD=${2:-"error"}       # Second argument: keyword to search (default: 'error')

# --- Counter variable to track how many matches we find ---
COUNT=0

# --- Store matching lines for display later ---
MATCHES=()                  # Array to hold matching lines

# --- Maximum retry attempts for empty file check ---
MAX_RETRIES=3

echo "============================================================"
echo "        Log File Analyzer"
echo "        OSS Audit — Python"
echo "============================================================"
echo ""
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""
echo "------------------------------------------------------------"

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  ERROR: No log file specified."
    echo ""
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    echo ""
    exit 1
fi

# --- Check that the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: File '$LOGFILE' not found."
    echo "  Please provide a valid log file path."
    echo ""
    # Suggest some common log files to try
    echo "  Common log files to try:"
    echo "    /var/log/syslog        (Debian/Ubuntu)"
    echo "    /var/log/messages      (RHEL/CentOS/Fedora)"
    echo "    /var/log/dnf.log       (Fedora package manager)"
    echo "    /var/log/apt/history.log (Ubuntu package manager)"
    exit 1
fi

# =====================================================================
# DO-WHILE STYLE RETRY: Check if the file is empty
# Bash doesn't have a built-in do-while, so we simulate it with a
# while loop and a break condition — a common Bash pattern.
# =====================================================================
RETRY=0
while true; do
    # Check if the file is empty using -s (true if file has size > 0)
    if [ -s "$LOGFILE" ]; then
        break  # File has content — proceed
    fi

    RETRY=$((RETRY + 1))  # Increment retry counter

    # If we've exhausted retries, exit with a message
    if [ $RETRY -ge $MAX_RETRIES ]; then
        echo "  WARNING: '$LOGFILE' appears to be empty after $MAX_RETRIES checks."
        echo "  Nothing to analyze. Exiting."
        exit 0
    fi

    echo "  File appears empty. Retry $RETRY of $MAX_RETRIES..."
    sleep 1  # Wait 1 second before retrying (useful for growing log files)
done

echo "  File confirmed: '$LOGFILE' contains data."
echo ""

# =====================================================================
# MAIN ANALYSIS: while-read loop
# Reads the log file one line at a time. For each line, checks if it
# contains the keyword (case-insensitive via grep -i). If it does,
# increments COUNT and stores the line in the MATCHES array.
# =====================================================================
echo "  Scanning log file..."
echo ""

while IFS= read -r LINE; do
    # grep -iq: -i = case insensitive, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment the match counter
        MATCHES+=("$LINE")     # Append matching line to the array
    fi
done < "$LOGFILE"              # Feed the file into the while loop via stdin

# =====================================================================
# RESULTS SUMMARY
# =====================================================================
echo "------------------------------------------------------------"
echo "  RESULTS SUMMARY"
echo "------------------------------------------------------------"
echo ""

# Get total line count of the file for context
TOTAL_LINES=$(wc -l < "$LOGFILE")
echo "  Total lines in file : $TOTAL_LINES"
echo "  Keyword matches     : $COUNT"

# Calculate percentage if total lines > 0 to avoid divide-by-zero
if [ $TOTAL_LINES -gt 0 ]; then
    # Bash only does integer math; multiply first to preserve precision
    PERCENT=$(( (COUNT * 100) / TOTAL_LINES ))
    echo "  Match percentage    : ~${PERCENT}%"
fi

echo ""

# --- Display the last 5 matching lines ---
# This is done using tail on the MATCHES array (simulated via printf + tail)
if [ $COUNT -gt 0 ]; then
    echo "------------------------------------------------------------"
    echo "  LAST 5 MATCHING LINES (containing '$KEYWORD')"
    echo "------------------------------------------------------------"
    echo ""

    # printf each match to a temp stream, then use tail to get last 5
    # This neatly handles the case where there are fewer than 5 matches
    printf '%s\n' "${MATCHES[@]}" | tail -5 | while IFS= read -r MATCH_LINE; do
        # Truncate very long lines for readability (show first 100 chars)
        echo "  > ${MATCH_LINE:0:100}"
    done

    echo ""
    echo "  (Showing up to last 5 of $COUNT matches)"
else
    echo "  No lines containing '$KEYWORD' were found in this file."
fi

echo ""
echo "============================================================"
echo "  End of Log File Analyzer"
echo "============================================================"

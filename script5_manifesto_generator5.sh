#!/bin/bash
# =============================================================================
# Script 5: Open Source Manifesto Generator
# Author: Anika Gupta 
# Registration Number: 24BCE10156
# Course: Open Source Software | Chosen Software: Python
# Description: Asks the user three interactive questions, then composes a
#              personalised open source philosophy statement and saves it
#              to a .txt file. Demonstrates: read for user input, string
#              concatenation, writing to file with >, date command, and
#              alias concept demonstrated via comments.
# =============================================================================

# --- Alias concept demonstrated ---
# In interactive Bash sessions, you can create shorthand commands with aliases.
# For example, to make 'today' an alias for the date command:
#   alias today='date "+%d %B %Y"'
# Aliases are session-scoped and not inherited by scripts (they live in .bashrc).
# In scripts we use functions or variables instead — as shown below.

# --- Function to act like an alias for formatted date ---
# This is the scripting equivalent of: alias today='date "+%d %B %Y"'
formatted_date() {
    date '+%d %B %Y'
}

# --- Function to print a decorative separator line ---
separator() {
    echo "============================================================"
}

# --- Output file: named after the current user for uniqueness ---
OUTPUT="manifesto_$(whoami).txt"

# --- Clear the screen for a clean presentation ---
clear

separator
echo "        Open Source Manifesto Generator"
echo "        OSS Audit — Python"
separator
echo ""
echo "  This script will generate a personalised open source"
echo "  philosophy statement based on your answers."
echo ""
echo "  Answer three short questions honestly."
echo "  Your manifesto will be saved to: $OUTPUT"
echo ""
separator
echo ""

# =====================================================================
# USER INPUT: read -p prompts the user and stores the answer in a variable
# =====================================================================

# Question 1: An open-source tool they use every day
read -p "  1. Name one open-source tool you use every day: " TOOL

# Validate that the user didn't leave it blank — loop until answered
while [ -z "$TOOL" ]; do
    echo "     Please enter a tool name (e.g., Python, Git, Firefox)."
    read -p "  1. Name one open-source tool you use every day: " TOOL
done

echo ""

# Question 2: What freedom means to them in one word
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Validate non-empty input
while [ -z "$FREEDOM" ]; do
    echo "     Please enter one word (e.g., choice, openness, power)."
    read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
done

echo ""

# Question 3: Something they would build and share freely
read -p "  3. Name one thing you would build and share freely: " BUILD

# Validate non-empty input
while [ -z "$BUILD" ]; do
    echo "     Please enter something you'd build (e.g., a web app, a tool, a game)."
    read -p "  3. Name one thing you would build and share freely: " BUILD
done

echo ""
separator
echo ""
echo "  Generating your Open Source Manifesto..."
echo ""
sleep 1  # Brief pause for effect

# --- Capture the current date using our function ---
DATE=$(formatted_date)

# =====================================================================
# WRITE TO FILE: Using > to create/overwrite the file,
# then >> to append additional lines.
# String concatenation in Bash is done by placing variables directly
# inside double-quoted strings: "Hello $NAME, welcome to $PLACE"
# =====================================================================

# Create the file and write the header (> overwrites if file already exists)
echo "============================================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated on: $DATE" >> "$OUTPUT"
echo "  By: $(whoami) | OSS Audit — Python" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Compose the personalised paragraph using string concatenation ---
# Each variable is embedded directly into the double-quoted strings
echo "  Every day, I rely on $TOOL — a piece of software that" >> "$OUTPUT"
echo "  someone built, shared, and trusted the world to use freely." >> "$OUTPUT"
echo "  They asked for nothing in return except that the spirit of" >> "$OUTPUT"
echo "  openness be kept alive." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "  To me, freedom in software means $FREEDOM. Not just the" >> "$OUTPUT"
echo "  freedom to use a program, but the freedom to understand it," >> "$OUTPUT"
echo "  to question it, to fix it, and to pass it on better than" >> "$OUTPUT"
echo "  you found it. That is what separates open source from" >> "$OUTPUT"
echo "  simply free-of-charge." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "  One day, I intend to build $BUILD and release it openly —" >> "$OUTPUT"
echo "  not because I have to, but because I understand what it" >> "$OUTPUT"
echo "  means to stand on the shoulders of those who did the same" >> "$OUTPUT"
echo "  for me. Python, Linux, Git, Firefox — none of these exist" >> "$OUTPUT"
echo "  without people who chose generosity over control." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "  I choose the same." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Add a closing section with the four freedoms of free software ---
echo "------------------------------------------------------------" >> "$OUTPUT"
echo "  THE FOUR FREEDOMS I COMMIT TO (GNU Free Software Definition)" >> "$OUTPUT"
echo "------------------------------------------------------------" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Freedom 0: The freedom to run the program as I wish." >> "$OUTPUT"
echo "  Freedom 1: The freedom to study how the program works" >> "$OUTPUT"
echo "             and change it." >> "$OUTPUT"
echo "  Freedom 2: The freedom to redistribute copies to help" >> "$OUTPUT"
echo "             others." >> "$OUTPUT"
echo "  Freedom 3: The freedom to distribute copies of my modified" >> "$OUTPUT"
echo "             versions to others." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  -- Signed: $(whoami) | $DATE" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# =====================================================================
# DISPLAY: Show the generated manifesto in the terminal
# =====================================================================
echo "  Manifesto saved to: $OUTPUT"
echo ""
separator
echo ""

# cat reads the file and prints it to stdout
cat "$OUTPUT"

echo ""
separator
echo "  Your manifesto has been saved. Share it, commit it to"
echo "  your GitHub repo, or print it — it belongs to you."
separator

#!/bin/bash
# Script 1: Python System Identity Report
# Author: Harshita (24BCE10476)
# Course: Open Source Software
# Software Choice: Python (FOSS Audit)

# --- Variables ---
# I am updating the choice to Python to reflect my new audit focus
STUDENT_NAME="Harshita"
SOFTWARE_CHOICE="Python"
REG_NO="24BCE10476"

# --- System info ---
# Capturing real-time system data using command substitution
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)

# --- Python Specific Data ---
# 1. Distro Name: Identifies the Ubuntu environment
DISTRO=$(lsb_release -ds) 
# 2. Date: Formatted for readability 
CURRENT_DATE=$(date "+%Y-%m-%d %H:%M:%S")
# 3. Python Version: Adding a specific check for Python's presence
PYTHON_VER=$(python3 --version 2>/dev/null || echo "Not Installed")

# --- Display ---
# Formatting the output for the report screenshot
echo "=========================================="
echo "    OSS Audit Identity Report - $STUDENT_NAME"
echo "    Registration No: $REG_NO"
echo "=========================================="
echo "Chosen Software     : $SOFTWARE_CHOICE"
echo "Python Version      : $PYTHON_VER"
echo "------------------------------------------"
echo "Operating System    : $DISTRO"
echo "Kernel Version      : $KERNEL"
echo "Current User        : $USER_NAME"
echo "System Uptime       : $UPTIME"
echo "Current Date/Time   : $CURRENT_DATE"
echo "------------------------------------------"
# Note: Python uses the PSF License, which is GPL-compatible but distinct.
echo "Note: This software is covered by the Python Software Foundation License."
echo "=========================================="

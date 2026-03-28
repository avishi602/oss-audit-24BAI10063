#!/bin/bash
# Script 1: System Identity Report
# Author: Avishi Verma

STUDENT_NAME="Avishi Verma"
SOFTWARE_CHOICE="Git"

KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DATE=$(date)
DISTRO=$(lsb_release -d | awk -F"\t" '{print $2}')

echo "================================"
echo "Open Source Audit — $STUDENT_NAME"
echo "================================"
echo "Software Choice : $SOFTWARE_CHOICE"
echo "Distribution    : $DISTRO"
echo "Kernel Version  : $KERNEL"
echo "Current User    : $USER_NAME"
echo "System Uptime   : $UPTIME"
echo "Current Date    : $DATE"

echo ""
echo "This Linux system is licensed under the GNU General Public License (GPL)."

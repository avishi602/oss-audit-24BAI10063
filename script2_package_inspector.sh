#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Avishi Verma

PACKAGE="git"

echo "Checking if $PACKAGE is installed..."
echo "------------------------------------"

if dpkg -l | grep -q $PACKAGE
then
    echo "$PACKAGE is installed on this system."
    echo ""
    echo "Package details:"
    git --version
else
    echo "$PACKAGE is NOT installed."
fi

echo ""
echo "Open Source Philosophy Note:"
case $PACKAGE in
    git) echo "Git: a distributed version control system created by Linus Torvalds to support open collaboration." ;;
    vlc) echo "VLC: open-source multimedia player that supports almost every format." ;;
    firefox) echo "Firefox: a browser built to promote an open and accessible web." ;;
    mysql) echo "MySQL: an open-source relational database used worldwide." ;;
esac

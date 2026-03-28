#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Avishi Verma

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "----------------------"

for DIR in "${DIRS[@]}"
do
 if [ -d "$DIR" ]; then

 PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
 SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)

 echo "$DIR => Permissions: $PERMS | Size: $SIZE"

 else
 echo "$DIR does not exist on this system"
 fi
done

echo ""
echo "Checking Git configuration directory..."

if [ -d "$HOME/.gitconfig" ]; then
 echo "Git config exists."
else
 echo "Git config file not created yet."
fi

#!/bin/bash
# AutoShield - Storage Monitor

# Colors
GREEN="\033[32m"
RED="\033[31m"
NC="\033[0m"   # reset

# Disk usage alert
df -h | awk -v RED="$RED" -v NC="$NC" 'NR>1 {if($5+0 > 80) print RED "[ALERT]" NC " " $6 " partition is above 80%"}'

# Clean temp files
rm -rf /tmp/* /var/tmp/*
echo -e "${GREEN}[OK]${NC} Temp files cleaned"


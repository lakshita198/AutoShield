#!/bin/bash
# AutoShield - Daily Report

# Colors
GREEN="\033[1;32m"
NC="\033[0m"   # reset

LOGFILE="/var/log/autoshield/daily_report.txt"

{
    echo "===== AutoShield Report ====="
    date
    echo
    echo "--- Logged In Users ---"
    who
    echo
    echo "--- Failed SSH Logins ---"
    lastb | head
    echo
    echo "--- Disk Usage ---"
    df -h
    echo
    echo "--- Active Services ---"
    systemctl is-active sshd firewalld chronyd
    echo "============================="
} > "$LOGFILE"

# Color applied, output text same
echo -e "${GREEN}[OK]${NC} Report generated at $LOGFILE"


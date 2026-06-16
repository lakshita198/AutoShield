#!/bin/bash
# AutoShield - Firewall & Security Monitor

# Colors
GREEN="\033[32m"
RED="\033[31m"
NC="\033[0m"   # reset

# Basic firewall rules (avoid warnings if already enabled)
if ! firewall-cmd --list-services | grep -qw ssh; then
    firewall-cmd --permanent --add-service=ssh
fi
if ! firewall-cmd --list-services | grep -qw http; then
    firewall-cmd --permanent --add-service=http
fi
#firewall-cmd --permanent --remove-service=ftp
firewall-cmd --reload

echo -e "${GREEN}[OK]${NC} Firewall rules applied"

# Detect failed SSH attempts & block
FAIL_IPS=$(journalctl -u sshd | grep "Failed password" | awk '{print $(NF-3)}' | sort | uniq -c | awk '$1 > 3 {print $2}')
for ip in $FAIL_IPS; do
    firewall-cmd --permanent --add-rich-rule="rule family='ipv4' source address='$ip' reject"
    echo -e "${RED}[ALERT]${NC} Blocked IP $ip due to failed logins"
done

# Ensure SELinux enforcing
if [ "$(getenforce)" != "Enforcing" ]; then
    setenforce 1
    echo -e "${GREEN}[OK]${NC} SELinux set to Enforcing"
fi


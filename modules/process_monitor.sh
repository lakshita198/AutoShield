
#!/bin/bash
# AutoShield - Process & Service Monitor

# Colors
GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
RESET="\e[0m"

# Kill brute-force SSH attempts (more than 5 failed logins)
FAILED=$(lastb | wc -l)
if [ "$FAILED" -gt 5 ]; then
    echo -e "${RED}[ALERT]${RESET} Too many failed SSH logins detected! ($FAILED attempts)"
fi

# Ensure critical services are running
SERVICES="sshd firewalld chronyd"

for svc in $SERVICES; do
    if systemctl is-active --quiet "$svc"; then
        echo -e "${GREEN}[OK]${RESET} $svc is running"
    else
        echo -e "${YELLOW}[WARN]${RESET} $svc is down! Restarting..."
        systemctl start "$svc"
        if systemctl is-active --quiet "$svc"; then
            echo -e "${GREEN}[OK]${RESET} $svc restarted successfully"
        else
            echo -e "${RED}[ERROR]${RESET} Failed to restart $svc"
        fi
    fi
done


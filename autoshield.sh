#!/bin/bash
# AutoShield Master Script

/opt/autoshield/modules/user_mgmt.sh
/opt/autoshield/modules/process_monitor.sh
/opt/autoshield/modules/storage_guard.sh
/opt/autoshield/modules/firewall_guard.sh
/opt/autoshield/modules/backup.sh
/opt/autoshield/modules/report.sh


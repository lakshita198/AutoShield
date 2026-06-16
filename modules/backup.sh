#!/bin/bash
# AutoShield - Backup & Recovery

# Colors
GREEN="\033[1;32m"
NC="\033[0m"   # reset

BACKUP_DIR="/backup"
mkdir -p "$BACKUP_DIR"

DATE=$(date +%F)
BACKUP_FILE="$BACKUP_DIR/home_backup_$DATE.tar.gz"

# Create backup without noisy warnings
tar --warning=no-file-ignored -czf "$BACKUP_FILE" -C / home

# Keep only last 7 backups
ls -1t "$BACKUP_DIR"/home_backup_*.tar.gz | tail -n +8 | xargs rm -f

# Color applied, output text same
echo -e "${GREEN}[OK]${NC} Backup completed at $BACKUP_FILE"


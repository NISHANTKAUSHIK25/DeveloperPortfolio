#!/bin/bash

SOURCE_DIR="$HOME/developer-portfolio"
BACKUP_DIR="$HOME/capstone_backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/portfolio_backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "===== BACKUP PROCESS ====="
echo "Source: $SOURCE_DIR"
echo "Backup location: $BACKUP_FILE"

tar --exclude='.git' -czf "$BACKUP_FILE" -C "$HOME" developer-portfolio

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file details:"
    ls -lh "$BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi

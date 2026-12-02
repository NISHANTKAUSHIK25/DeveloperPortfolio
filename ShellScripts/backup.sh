#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <source-folder>"
    exit 1
fi

SOURCE_DIR=$(realpath "$1")

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

echo "===== BACKUP PROCESS ====="
echo "Source: $SOURCE_DIR"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup completed successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    echo "$(date): SUCCESS - $BACKUP_FILE - $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed!"
    echo "$(date): FAILED - $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi

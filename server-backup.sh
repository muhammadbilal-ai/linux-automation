#!/bin/bash

SOURCE="/srv/app-data/"
DESTINATION="/backup/server-data/"
LOG="/var/log/server-backup/backup.log"

echo "========================================" >> "$LOG"
echo "Backup started: $(date)" >> "$LOG"

rsync -av "$SOURCE" "$DESTINATION" >> "$LOG" 2>&1

if [ $? -eq 0 ]; then
    echo "Backup completed successfully: $(date)" >> "$LOG"
else
    echo "Backup FAILED: $(date)" >> "$LOG"
fi

echo "========================================" >> "$LOG"

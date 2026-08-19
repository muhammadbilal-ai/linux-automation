# Linux Automation Scripts

This repository contains Linux administration and automation scripts.

## Backup Automation

The backup script uses:

- Bash
- Rsync
- Cron

### Backup Flow

/srv/app-data
    ↓
Bash script
    ↓
Rsync
    ↓
/backup/server-data
    ↓
Backup log

## Cron Schedule

The backup is scheduled to run daily at 2:00 AM:

0 2 * * * /usr/local/bin/server-backup.sh

## Manual Execution

sudo ./server-backup.sh

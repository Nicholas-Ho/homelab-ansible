#!/bin/bash
set -euo pipefail

BACKUP_HOME=/home/nicholas

/usr/bin/rclone sync "$BACKUP_HOME" onedrive-crypt:home/ \
  --checkers=4 --transfers=4 --onedrive-chunk-size=10M \
  --exclude-from="$BACKUP_HOME/.config/rclone/excludes.txt" \
  --backup-dir="onedrive-crypt:incrementals/$(date +%Y%m%d.%H%M%S)" \
  --config="$BACKUP_HOME/.config/rclone/rclone.conf"

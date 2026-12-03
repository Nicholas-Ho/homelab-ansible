#!/bin/bash
set -euo pipefail

/usr/bin/rclone sync "$HOME" onedrive-crypt:home/ \
  --checkers=4 --transfers=4 --onedrive-chunk-size=10M \
  --exclude-from="$HOME/.config/rclone/excludes.txt" \
  --backup-dir="onedrive-crypt:incrementals/$(date +%Y%m%d.%H%M%S)"

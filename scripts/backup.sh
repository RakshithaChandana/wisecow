#!/usr/bin/env bash

LOG=backup.log
SRC=$1
DEST=$2

report() { echo "$(date '+%F %T') $1" | tee -a "$LOG"; }

if [ $# -ne 2 ]; then
  echo "Usage: $0 SOURCE_DIR DESTINATION"; exit 1
fi
if [ ! -d "$SRC" ]; then
  report "FAILED: folder $SRC not found"; exit 1
fi

FILE="/tmp/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

if ! tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
  report "FAILED: could not compress $SRC"; rm -f "$FILE"; exit 1
fi

if rsync -a "$FILE" "$DEST/"; then
  report "SUCCESS: $(basename "$FILE") copied to $DEST"
  rm -f "$FILE"
else
  report "FAILED: could not copy to $DEST"
  rm -f "$FILE"; exit 1
fi
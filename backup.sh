#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"
SRC="/srv/$TEAM"

if [ ! -d "$SRC" ]; then
    echo "$SRC does not exist"
    exit 1
fi

mkdir -p /srv/backups
DATE=$(date +%F)
DEST="/srv/backups/${TEAM}_${DATE}.tar.gz"

tar -czf "$DEST" "$SRC"
echo "Backup saved to $DEST"

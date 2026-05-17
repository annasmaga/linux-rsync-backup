#!/bin/bash
SRC="/root/"
DST="/tmp/backup/"
TAG="home-backup"
ERR=/tmp/home-backup.err
mkdir -p "$DST"
if rsync -a --delete --checksum --exclude='.*' "$SRC" "$DST" 2>"$ERR"; then
  logger -t "$TAG" "Backup of $SRC to $DST completed successfully"
else
  logger -t "$TAG" -p user.err "Backup FAILED: $(cat $ERR)"
fi

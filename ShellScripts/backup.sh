#!/bin/bash

echo "================================"
echo "       BACKUP SCRIPT"
echo "================================"

SOURCE_DIR="${1:-$HOME}"
BACKUP_DIR="$HOME/backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

echo "Source Folder: $SOURCE_DIR"
echo "Backup Location: $BACKUP_DIR"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source folder does not exist!"
    exit 1
fi

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup File: $BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi

echo "================================"

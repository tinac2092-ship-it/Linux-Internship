#!/bin/bash

# Automated dated backup script

SOURCE="sample-data"
BACKUP="backups"
DATE=$(date +%Y-%m-%d)

DESTINATION="$BACKUP/backup-$DATE"

# Check whether source directory exists

if [ ! -d "$SOURCE" ]
then
    echo "Error: Source directory not found"
    exit 1
fi

# Create backup directory

mkdir -p "$DESTINATION"

# Copy source files

if cp -r "$SOURCE/." "$DESTINATION/"
then
    echo "Backup completed successfully"
    echo "Backup location: $DESTINATION"
    exit 0
else
    echo "Backup failed"
    exit 1
fi



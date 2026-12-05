#!/bin/bash

# 1. Check that an argument is provided
if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

mkdir -p "$BACKUP_DIR"

# 2. Check that the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    echo "[$LOG_TIME] FAILED: Source folder '$SOURCE_FOLDER' not found." >> "$LOG_FILE"
    exit 1
fi

# 3. Create compressed backup archive
PARENT_DIR=$(dirname "$(realpath "$SOURCE_FOLDER")")
TARGET_NAME=$(basename "$(realpath "$SOURCE_FOLDER")")

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$TARGET_NAME"; then
    # 4. Print success message with filename and size
    BACKUP_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "File : $ARCHIVE_PATH"
    echo "Size : $BACKUP_SIZE"

    # 5. Append log line with timestamp and result
    echo "[$LOG_TIME] SUCCESS: Created $ARCHIVE_NAME ($BACKUP_SIZE) from $SOURCE_FOLDER" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive."
    echo "[$LOG_TIME] FAILED: Tar error while backing up $SOURCE_FOLDER" >> "$LOG_FILE"
    exit 1
fi

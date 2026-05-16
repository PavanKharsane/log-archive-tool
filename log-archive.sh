#!/bin/bash

# Check if directory argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

# Log directory provided by user
LOG_DIR=$1

# Check if directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# Create archive directory if not exists
ARCHIVE_DIR="archived_logs"
mkdir -p "$ARCHIVE_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Archive name
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"

# Log file
LOG_FILE="$ARCHIVE_DIR/archive_log.txt"

# Create compressed archive
if sudo tar -czf "$ARCHIVE_DIR/$ARCHIVE_NAME" "$LOG_DIR" 2>/dev/null; then

    # Save log entry
    echo "$(date +"%Y-%m-%d %H:%M:%S") - Archived $LOG_DIR into $ARCHIVE_NAME" >> "$LOG_FILE"

    echo "Archive created successfully:"
    echo "$ARCHIVE_DIR/$ARCHIVE_NAME"

else
    echo "Archive creation failed. Please check directory permissions."
fi


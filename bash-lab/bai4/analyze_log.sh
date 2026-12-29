#!/bin/bash

LOG_FILE="system_log.txt"

if [ -f "$LOG_FILE" ]; then
    echo "Analyzing log file: $LOG_FILE"
    while read -r line; do
        if echo "$line" | grep -q "Warning"; then
            echo "⚠️ Warning found: $line"
        fi
    done < "$LOG_FILE"
else
    echo "File log does not exist."
fi
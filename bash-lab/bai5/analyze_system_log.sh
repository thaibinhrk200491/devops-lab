#!/bin/bash

LOG_FILE="system_log.txt"

# Kiểm tra file
if [ ! -f "$LOG_FILE" ]; then
    echo "Log file does not exist"
    exit 1
fi

# Grep: Tìm lỗi
echo "***** Searching for errors in the log file..."
grep "ERROR" "$LOG_FILE"

# Awk: Trích xuất % usage
echo "***** Extracting usage from the log file..."
awk '/usage/ {print $6}' "$LOG_FILE"

# Sed: Thay ERROR bằng WARNING
echo "***** Replacing ERROR with WARNING in the log file..."
sed 's/ERROR/WARNING/g' "$LOG_FILE"

# Ghi log đã xử lý
sed 's/ERROR/WARNING/' "$LOG_FILE" > "processed_log.txt"
echo "Log đã xử lý lưu vào processed_log.txt"
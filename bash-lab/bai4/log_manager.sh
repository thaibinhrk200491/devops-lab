#!/bin/bash
LOG_FILE="system_log.txt"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Ghi thông tin hệ thống vào file log
echo "Checking system on $(hostname)"  > "$LOG_FILE"

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{printf "%.0f", $2 + $4}')

# Kiểm tra và cảnh báo
echo "Disk Usage: $DISK_USAGE%" >> "$LOG_FILE"
if [ "$DISK_USAGE" -gt 40 ]; then
    echo "[$TIMESTAMP] [Warning: Disk usage exceeds 40%!" >> "$LOG_FILE"
fi

echo "CPU Usage: $CPU_USAGE%" >> "$LOG_FILE"
if [ "$CPU_USAGE" -gt 80 ]; then
    echo "[$TIMESTAMP] [Warning: CPU usage exceeds 80%!" >> "$LOG_FILE"
fi

# Ghi thông tin vào file log
echo "***** Start to read log file..."
cat "$LOG_FILE"
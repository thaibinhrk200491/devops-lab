#!/bin/bash
HOSTNAME=$(hostname)
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
echo "System Information:"
echo "Hostname: $HOSTNAME"
echo "Disk Usage: $DISK_USAGE%"
echo "CPU Usage: $CPU_USAGE%"
printf "\n"
# Using bash options:
# -x: In từng lệnh khi chạy, giúp tìm lỗi.
# -n: Không chạy, chỉ check lỗi cú pháp.

# Check Disk
if [ "$DISK_USAGE" -gt 40 ]; then
    echo "Warning: Disk usage is above 40%."
else
    echo "Disk usage is within normal limits."
fi

# Check CPU
if [ "$(echo "$CPU_USAGE > 80" | bc)" -eq 1 ]; then
    echo "Warning: CPU usage is above 80%."
else
    echo "CPU usage is within normal limits."
fi

# Check file system log
LOG_FILE="/var/log/syslog"
if [ -f "$LOG_FILE" ]; then
    echo "Log file $LOG_FILE exists."
else
    echo "Log file $LOG_FILE does not exist."
fi

# Check disk for deployment
if [ "$DISK_USAGE" -lt 90 ]; then
    echo "Enough space, starting deploy..."
else
    echo "Disk nearly full, postponing deploy!"
    exit 1
fi
#!/bin/bash
HOSTNAME=$(hostname)
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
echo "System Information:"
echo "Hostname: $HOSTNAME"
echo "Disk Usage: $DISK_USAGE%"
echo "CPU Usage: $CPU_USAGE%"

# Using bash options:
# -x: In từng lệnh khi chạy, giúp tìm lỗi.
# -n: Không chạy, chỉ check lỗi cú pháp.

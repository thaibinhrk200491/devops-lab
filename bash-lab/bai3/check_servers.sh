#!/bin/bash

# Danh sách server (thay bằng IP thật khi dùng SSH - bài 13)
SERVERS="server1 server2 server3"

for SERVER in $SERVERS
do
    echo "Checking $SERVER..."
    # Giả lập disk usage (thay bằng SSH thực tế sau)
    DISK=$((RANDOM % 100))  # Số ngẫu nhiên 0-99
    if [ $DISK -gt 80 ]; then
        echo "Warning: Disk on $SERVER exceeds $DISK% (threshold 80%)"
    else
        echo "Disk on $SERVER is normal: $DISK%"
    fi
done
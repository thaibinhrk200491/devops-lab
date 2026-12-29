#!/bin/bash

# Giả lập kiểm tra service (thay bằng lệnh thực tế như 'systemctl')
COUNT=0
MAX_WAIT=10
SERVICE_NAME="sshd"

while [ $COUNT -lt $MAX_WAIT ]
do
    if systemctl is-active --quiet $SERVICE_NAME; then
        echo "Service is running after $COUNT seconds!"
        exit 0
    fi
    echo "Waiting for service... ($COUNT/$MAX_WAIT)"
    COUNT=$((COUNT + 1))
    sleep 1
done

echo "Timeout: Service is not running after $MAX_WAIT seconds"
exit 1
#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

YOLO_PID="$(pgrep -f "yolo")"

nohup pidstat -durh \
    -p "$YOLO_PID" \
        1 > /mnt/Burak2/ros-device-control/benchmarks/$(date +%Y%m%d_%H%M%S)_pidstat.log 2>&1 < /dev/null &
EOF

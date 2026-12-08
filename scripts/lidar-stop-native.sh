#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

LIDAR_PID="$(pgrep -f "hesai")"

kill -s SIGKILL $LIDAR_PID
EOF

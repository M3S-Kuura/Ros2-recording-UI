#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

YOLO_PID="$(pgrep -f "yolo")"

kill -s SIGKILL $YOLO_PID

sleep 3

pgrep -f "yolo"
EOF

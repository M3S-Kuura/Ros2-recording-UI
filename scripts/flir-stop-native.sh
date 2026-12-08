#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

ROS2_PID="$(pgrep -f "ros2 launch")"
FLIR0_PID="$(pgrep -f "flir_0")"
FLIR1_PID="$(pgrep -f "flir_1")"

kill -s SIGKILL $ROS2_PID $FLIR0_PID $FLIR1_PID

sleep 3

pgrep -f "flir_"
EOF

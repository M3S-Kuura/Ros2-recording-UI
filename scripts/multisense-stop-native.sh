#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'
MULTISENSE_ROS_PID="$(pgrep -f "multisense_ros")"
MULTISENSE_LAUNCH_PID="$(pgrep -f "multisense_launch")"

kill -s SIGKILL $MULTISENSE_ROS_PID $MULTISENSE_LAUNCH_PID
EOF

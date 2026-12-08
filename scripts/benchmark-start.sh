#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

ROS2_PID="$(pgrep -f "ros2")"
FLIR0_PID="$(pgrep -f "flir_0")"
FLIR1_PID="$(pgrep -f "flir_1")"
echo $ROS2_PID
echo $FLIR0_PID
echo $FLIR1_PID

nohup pidstat -durh -p $ROS2_PID,$FLIR0_PID,$FLIR1_PID 1 > $(date +%Y%m%d_%H%M%S)_pidstat.log > /dev/null 2>&1 &
nohup tegrastats > $(date +%Y%m%d_%H%M%S)_tegrastats.log > /dev/null 2>&1 &

EOF

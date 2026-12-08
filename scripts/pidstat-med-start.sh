#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

FLIR0_PID="$(pgrep -f "flir_0")"
FLIR1_PID="$(pgrep -f "flir_1")"
MULTISENSE_ROS_PID="$(pgrep -f "multisense_ros")"
MULTISENSE_LAUNCH_PID="$(pgrep -f "multisense_launch")"
LIDAR_PID="$(pgrep -f "hesai")"
ROSBAG_PID="$(pgrep -f "rosbag2")"

nohup pidstat -durh \
    -p "$FLIR0_PID,$FLIR1_PID,$MULTISENSE_ROS_PID,$MULTISENSE_LAUNCH_PID,$LIDAR_PID,$ROSBAG_PID" \
        1 > /mnt/Burak2/ros-device-control/benchmarks/$(date +%Y%m%d_%H%M%S)_pidstat.log 2>&1 < /dev/null &
EOF

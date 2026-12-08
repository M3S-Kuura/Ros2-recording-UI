#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

# Get PID of each of the tests/drivers
ROS2_PID="$(pgrep -f "ros2")"
FLIR0_PID="$(pgrep -f "flir_0")"
FLIR1_PID="$(pgrep -f "flir_1")"
YOLO_PID="$(pgrep -f "yolo")"
MULTISENSE_PID="$(pgrep -f "multisense_launch")"
LIDAR_PID="$(pgrep -f "lidar_launch")"

echo $ROS2_PID
echo $FLIR0_PID
echo $FLIR1_PID
echo $YOLO_PID
echo $MULTISENSE_PID
echo $LIDAR_PID

# Start recording the stats of the drivers, with pidstat recording the memory, cpu etc usage of the processes,
# and tegrastats recording power usage of the Orin
# nohup pidstat -durh -p $ROS2_PID,$FLIR0_PID,$FLIR1_PID,$YOLO_PID,$MULTISENSE_PID,$LIDAR_PID 1 > /mnt/Burak2/ros-device-control/benchmarks/$(date +%Y%m%d_%H%M%S)_pidstat.log > /dev/null 2>&1 &
nohup tegrastats > /mnt/Burak2/ros-device-control/benchmarks/$(date +%Y%m%d_%H%M%S)_tegrastats.log > /dev/null 2>&1 &
echo "works"

EOF

#!/bin/bash

set -euo pipefail

source config.env

sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.250 << 'EOF'

ip link set can6 down || true
ip link set can6 type can bitrate 500000
ip link set can6 up

ip link set can4 down || true
ip link set can4 type can bitrate 500000
ip link set can4 up

nohup candump -ta can6 >> /mnt/Burak2/ros-device-control/bags/toyota_CAN_$(date +%Y%m%d_%H%M%S).log 2>&1 </dev/null &
nohup candump -ta can4 >> /mnt/Burak2/ros-device-control/bags/toyota_GPS_$(date +%Y%m%d_%H%M%S).log 2>&1 </dev/null &

EOF

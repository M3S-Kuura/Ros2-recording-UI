#!/bin/bash

set -e pipefail

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

export ROS_DOMAIN_ID=69

cd /mnt/Burak2/ros-device-control

source install/setup.bash

export RECORDER_PARAMS_FILE="config/recorder_compression_params.yaml"

nohup ros2 launch launch/recorder_launch.py > /dev/null 2>&1 & 

EOF

#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << EOF

export ROS_DOMAIN_ID=69

source /mnt/Burak2/ros-device-control/install/setup.bash

nohup ros2 launch /mnt/Burak2/ros-device-control/launch/multisense_launch.py > /dev/null 2>&1 & 

EOF

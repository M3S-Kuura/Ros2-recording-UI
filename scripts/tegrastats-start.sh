#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << EOF 

tegrastats --logfile /mnt/Burak2/ros-device-control/benchmarks/$(date +%Y%m%d_%H%M%S)_tegrastats.log --start

EOF

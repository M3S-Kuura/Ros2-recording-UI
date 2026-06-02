#!/bin/bash

set -euo pipefail

ip link set can4 down || true
ip link set can4 type can bitrate 500000
ip link set can4 up

ip link set can2 down || true
ip link set can2 type can bitrate 500000
ip link set can2 up

nohup candump -ta -L can4 >> ./records/toyota_CAN_$(date +%Y%m%d_%H%M%S).log 2>&1 </dev/null &
nohup candump -ta -L can2 >> ./records/toyota_GPS_$(date +%Y%m%d_%H%M%S).log 2>&1 </dev/null &

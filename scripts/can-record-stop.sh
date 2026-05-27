#!/bin/bash

set -euo pipefail

source config.env

sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@"$MULTISENSE_COMPUTER_IP" << "EOF"

CAN_PID="$(pgrep -f "candump -ta can6")"
GPS_PID="$(pgrep -f "candump -ta can4")"

kill -s SIGINT $CAN_PID
kill -s SIGINT $GPS_PID

EOF


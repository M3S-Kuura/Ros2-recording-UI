#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << EOF

cd /mnt/Burak2/yolo-benchmark/

source venv/bin/activate

sleep 3 

nohup python3 yolo_testing.py > /dev/null 2>&1 & 

EOF

#!/bin/bash

set -e pipefail

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

# kill the container if it's up
CONTAINER_UP=$(docker ps -a --filter "name=ros-recorder" | grep ros-multisense)
if [[ ! -z CONTAINER_UP ]]; then
	docker compose -f /mnt/Burak2/ros-device-control/docker/recorder/docker-compose.yml down
fi
	
docker compose -f /mnt/Burak2/ros-device-control/docker/recorder/docker-compose.yml up -d

EOF

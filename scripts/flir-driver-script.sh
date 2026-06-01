#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

CONTAINER_UP=$(docker ps -a --filter "name=ros-flir" | grep ros-flir)
#
# kill the container if it's up
# new logs and ros cares about the order of starting up of systems
if [[ ! -z "$CONTAINER_UP" ]]; then
	docker compose -f /mnt/Burak2/ros-device-control/docker/nano/docker-compose.yml down
fi
	
docker compose -f /mnt/Burak2/ros-device-control/docker/nano/docker-compose.yml up -d

EOF


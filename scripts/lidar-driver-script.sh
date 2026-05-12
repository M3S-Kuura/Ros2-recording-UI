#!/bin/bash

# set -e pipefail

source ./config.env

# script to be sent on ctrl+c to kill the remote container
cleanup() {
	echo " Stopping remote container..."
	sshpass -p "$SSH_PASSWORD" ssh m3spi@192.168.88.247 \
		"docker compose -f ~/ros-device-control/docker/pi/docker-compose.yml down" || true
	exit 130
}

trap cleanup INT

sshpass -p "$SSH_PASSWORD" ssh m3spi@192.168.88.247 << 'EOF'

CONTAINER_UP=$(docker ps -a --filter "name=ros-lidar" | grep ros-lidar)
#
# kill the container if it's up
# new logs and ros cares about the order of starting up of systems
if [[ ! -z CONTAINER_UP ]]; then
	docker compose -f ~/ros-device-control/docker/pi/docker-compose.yml down
fi
	
docker compose -f ~/ros-device-control/docker/pi/docker-compose.yml up

EOF


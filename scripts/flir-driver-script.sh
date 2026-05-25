#!/bin/bash

# set -e pipefail

source ./config.env

# script to be sent on ctrl+c to kill the remote container
cleanup() {
	echo " Stopping remote container..."
	sshpass -p "$SSH_PASSWORD" ssh m3s@192.168.88.248 \
		"docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml down" || true
	exit 130
}

trap cleanup INT

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.248 << 'EOF'

CONTAINER_UP=$(docker ps -a --filter "name=ros-flir" | grep ros-flir)
#
# kill the container if it's up
# new logs and ros cares about the order of starting up of systems
if [[ ! -z CONTAINER_UP ]]; then
	docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml down
fi
	
docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml up -d

EOF


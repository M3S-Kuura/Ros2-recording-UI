#!/bin/bash

set -e pipefail

source ./config.env

# script to be sent on ctrl+c to stop the remote container
cleanup() {
	echo " Stopping remote container..."
	sshpass -p "$SSH_PASSWORD" ssh m3s@192.168.88.248 \
		"docker stop ros-flir" || true
	exit 130
}

trap cleanup INT

sshpass -p "$SSH_PASSWORD" ssh m3s@192.168.88.248 << 'EOF'

docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml up

EOF


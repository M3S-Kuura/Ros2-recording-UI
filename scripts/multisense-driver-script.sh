#!/bin/bash

set -e pipefail

CONTAINER_UP=$(docker ps -a --filter "name=ros-multisense" | grep ros-multisense)
# kill the container if it's up
# new logs and ros cares about the order of starting up of systems
if [[ ! -z CONTAINER_UP ]]; then
	docker compose -f /mnt/Burak2/ros-device-control/docker/orin/docker-compose.yml down
fi
	
docker compose -f /mnt/Burak2/ros-device-control/docker/orin/docker-compose.yml up


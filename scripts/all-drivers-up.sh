#!/bin/bash

# set -e pipefail

source ./config.env

./scripts/flir-driver-script.sh &
./scripts/multisense-driver-script.sh &
./scripts/lidar-driver-script.sh &

wait
# start lidar container
# sshpass -p "$SSH_PASSWORD" ssh m3spi@192.168.88.247 << 'EOF'
#
# CONTAINER_UP=$(docker ps -a --filter "name=ros-lidar" | grep ros-lidar)
#
# # kill the container if it's up
# # new logs and ros cares about the order of starting up of systems
# if [[ ! -z CONTAINER_UP ]]; then
# 	docker compose -f ~/ros-device-control/docker/pi/docker-compose.yml down
# fi
#
# docker compose -f ~/ros-device-control/docker/pi/docker-compose.yml up -d
#
# EOF
#
# # start multisense container
# sshpass -p "$SSH_PASSWORD" ssh m3s@192.168.88.250 << 'EOF'
#
# # kill the container if it's up
# CONTAINER_UP=$(docker ps -a --filter "name=ros-multisense" | grep ros-multisense)
# if [[ ! -z CONTAINER_UP ]]; then
# 	docker compose -f /mnt/Burak2/ros-device-control/docker/orin/docker-compose.yml down
# fi
#
# docker compose -f /mnt/Burak2/ros-device-control/docker/orin/docker-compose.yml up -d
#
# EOF
#
# # start flir container
# sshpass -p "$SSH_PASSWORD" ssh m3s@192.168.88.248 << 'EOF'
#
# CONTAINER_UP=$(docker ps -a --filter "name=ros-flir" | grep ros-flir)
# #
# # kill the container if it's up
# # new logs and ros cares about the order of starting up of systems
# if [[ ! -z CONTAINER_UP ]]; then
# 	docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml down
# fi
#
# docker compose -f ~/ros-device-control/docker/nano/docker-compose.yml up -d
#
# EOF


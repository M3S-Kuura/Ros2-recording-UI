#!/bin/bash

set -e pipefail

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.250 "docker compose -f /mnt/Burak2/ros-device-control/docker/recorder_compression/docker-compose.yml down"


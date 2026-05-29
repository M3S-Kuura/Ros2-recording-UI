#!/bin/bash

# set -e pipefail

source ./config.env

sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.247 reboot now
sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.248 reboot now
# sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.250 reboot now

echo "Reboot command sent to all computers"

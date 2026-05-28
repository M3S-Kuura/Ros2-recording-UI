#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o ConnectTimeout=10 m3s@192.168.88.250 "nohup ffmpeg -f alsa -channels 1 -i hw:DPWLLUCMIC,0 /mnt/Burak2/ros-device-control/bags/$(date +%Y%m%d_%H%M%S).wav >/tmp/ffmpeg.log 2>&1 < /dev/null &"

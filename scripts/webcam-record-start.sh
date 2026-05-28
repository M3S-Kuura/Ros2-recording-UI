#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.250 "
nohup ffmpeg \
	-thread_queue_size 4096 \
	-f v4l2 \
	-input_format mjpeg \
	-framerate 20 \
	-video_size 1280x720 \
	-i /dev/video0 \
	-thread_queue_size 4096 \
	-f alsa \
	-ac 1 \
	-ar 48000 \
	-i plughw:DPWLLUCMIC,0 \
	-c:v copy \
	-c:a aac \
	-b:a 128k \
	/mnt/Burak2/ros-device-control/bags/$(date +%Y%m%d_%H%M%S).mp4 \
	>/tmp/ffmpeg.log 2>&1 < /dev/null &"


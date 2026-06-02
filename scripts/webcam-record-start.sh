#!/bin/bash

set -e

nohup ffmpeg \
	-thread_queue_size 4096 \
	-f v4l2 \
	-input_format mjpeg \
	-framerate 20 \
	-video_size 1280x720 \
	-i /dev/video4 \
	-thread_queue_size 4096 \
	-f alsa \
	-ac 1 \
	-ar 48000 \
	-i plughw:DPWLLUCMIC,0 \
	-c:v copy \
	-c:a aac \
	-b:a 128k \
	./records/annotation_$(date +%Y%m%d_%H%M%S).mp4 \
	>/tmp/ffmpeg.log 2>&1 < /dev/null &


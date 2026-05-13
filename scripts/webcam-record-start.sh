#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3spi@"$LIDAR_COMPUTER_IP" "
nohup gst-launch-1.0 -q --no-position -e \
  v4l2src device=/dev/video0 do-timestamp=true ! \
  image/jpeg,width=1920,height=1080,framerate=30/1 ! \
  jpegdec ! \
  videoconvert ! \
  x264enc tune=zerolatency speed-preset=ultrafast bitrate=4000 ! \
  h264parse ! \
  queue ! \
  mux. \
  alsasrc device=hw:2,0 do-timestamp=true ! \
  audioconvert ! \
  audioresample ! \
  audio/x-raw,rate=48000,channels=2 ! \
  voaacenc ! \
  aacparse ! \
  queue ! \
  mux. \
  mp4mux name=mux faststart=true ! \
  filesink location=\$(date +%Y%m%d_%H%M%S).mp4 \
  >/tmp/gst.log 2>&1 < /dev/null &
"



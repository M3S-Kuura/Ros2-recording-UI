#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3spi@"$LIDAR_COMPUTER_IP" << "EOF"

WEBCAM_PID="$(pgrep -f "gst-launch-1.0.*filesink")"

kill -s SIGINT $WEBCAM_PID

EOF


#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$SSH_PASSWORD" ssh -o ConnectTimeout=10 m3s@192.168.88.250 << "EOF"

FFMPEG_PID="$(pgrep -f "ffmpeg")"

kill -s SIGINT $FFMPEG_PID

EOF


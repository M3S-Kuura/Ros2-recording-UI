#!/bin/bash

set -e

FFMPEG_PID="$(pgrep -f "ffmpeg")"

kill -s SIGINT $FFMPEG_PID

#!/bin/bash

set -euo pipefail


CAN_PID="$(pgrep -f "candump -ta can4")"
GPS_PID="$(pgrep -f "candump -ta can2")"

kill -s SIGINT $CAN_PID
kill -s SIGINT $GPS_PID

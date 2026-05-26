#!/bin/bash

set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

./scripts/flir-driver-script.sh &
./scripts/multisense-driver-script.sh &
./scripts/lidar-driver-script.sh &

wait


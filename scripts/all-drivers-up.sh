#!/bin/bash

# set -e pipefail

source ./config.env

./scripts/flir-driver-script.sh &
./scripts/multisense-driver-script.sh &
./scripts/lidar-driver-script.sh &

wait


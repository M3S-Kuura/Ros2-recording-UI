#!/bin/bash

set -euo pipefail

source ./config.env

echo "Setting up interface for CAN Bus"
sudo ip link set "$CAN_INTERFACE" down || true
sudo ip link set "$CAN_INTERFACE" type can bitrate 500000
sudo ip link set up "$CAN_INTERFACE"

echo "Setting up interface for GPS"
sudo ip link set "$GPS_INTERFACE" down || true
sudo ip link set "$GPS_INTERFACE" type can bitrate 500000
sudo ip link set up "$GPS_INTERFACE"

echo "Starting CAN Bus recording"
candump -ta "$CAN_INTERFACE" >> "toyota_CAN_$(date +%Y%m%d_%H%M%S).log" &

echo "Starting GPS recording"
candump -ta "$GPS_INTERFACE" >> "toyota_GPS_$(date +%Y%m%d_%H%M%S).log" &

wait

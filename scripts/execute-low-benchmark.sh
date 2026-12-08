#!/bin/bash
# LOW benchmark
# Runs drivers without recording

set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

test_type="docker"

touch benchmark_low.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting benchmark $test_type\n" >> benchmark_low.log

./scripts/tegrastats-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats started\n" >> benchmark_low.log

sleep 10

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting drivers\n" >> benchmark_low.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-start-native.sh &
  printf "$(date +%H:%M:%S_%d-%m-%Y) Started flirs\n" >> benchmark_low.log
  ./scripts/multisense-start-native.sh &
  printf "$(date +%H:%M:%S_%d-%m-%Y) Started multisense\n" >> benchmark_low.log
  ./scripts/lidar-start-native.sh &
  printf "$(date +%H:%M:%S_%d-%m-%Y) Started lidar\n" >> benchmark_low.log
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/flir-driver-script.sh &
  ./scripts/multisense-driver-script.sh &
  ./scripts/lidar-driver-script.sh &
fi

sleep 5

# This is done separately to ensure that the processes have started
./scripts/pidstat-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Pidstat started\n" >> benchmark_low.log

sleep 120

printf "$(date +%H:%M:%S_%d-%m-%Y) Stopping drivers\n" >> benchmark_low.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-stop-native.sh &
  ./scripts/multisense-stop-native.sh &
  ./scripts/lidar-stop-native.sh &
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/docker-stop-all.sh &
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers stopped\n" >> benchmark_low.log

sleep 10

./scripts/tegrastats-stop.sh &
./scripts/pidstat-stop.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats and Pidstat stopped\n" >> benchmark_low.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Benchmark finished\n" >> benchmark_low.log

mv benchmark_low.log benchmark_low_$(date +%H:%M:%S_%d-%m-%Y).log

wait


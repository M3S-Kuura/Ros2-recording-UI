#!/bin/bash
# HIGH benchmark
# Runs the YOLO model

set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

test_type="native"

touch benchmark_high.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting benchmark $test_type\n" >> benchmark_high.log

./scripts/tegrastats-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats started\n" >> benchmark_high.log

sleep 10

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting drivers\n" >> benchmark_high.log

if [[ $test_type == "native" ]]; then
  ./scripts/yolo-start-native.sh &
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/yolo-driver-script.sh &
fi

sleep 5

# This is done separately to ensure that the processes have started
./scripts/pidstat-yolo-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Pidstat started\n" >> benchmark_high.log

sleep 120

printf "$(date +%H:%M:%S_%d-%m-%Y) Stopping drivers\n" >> benchmark_high.log

if [[ $test_type == "native" ]]; then
  ./scripts/yolo-stop-native.sh &
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/yolo-driver-stop.sh &
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers stopped\n" >> benchmark_high.log

sleep 10

./scripts/tegrastats-stop.sh &
./scripts/pidstat-stop.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats and Pidstat stopped\n" >> benchmark_high.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Benchmark finished\n" >> benchmark_high.log

mv benchmark_high.log benchmark_high_$(date +%H:%M:%S_%d-%m-%Y).log

wait


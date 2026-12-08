#!/bin/bash
# medplus benchmark
# Runs drivers with recording and compression

set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

touch benchmark_medplus.log

test_type="native"

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting benchmark $test_type\n" >> benchmark_medplus.log

./scripts/tegrastats-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats started\n" >> benchmark_medplus.log

sleep 10

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting drivers and recording\n" >> benchmark_medplus.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-start-native.sh &
  ./scripts/multisense-start-native.sh &
  ./scripts/lidar-start-native.sh &

  sleep 10
  
  ./scripts/ros2-native-comp-record-start.sh
  
  sleep 10
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/flir-driver-script.sh &
  ./scripts/multisense-driver-script.sh &
  ./scripts/lidar-driver-script.sh &
   
  sleep 10

  ./scripts/ros2-record-comp-start.sh
  
  sleep 10
fi

# This is done separately to ensure that the processes have started
./scripts/pidstat-med-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers are up, benchmarking\n" >> benchmark_medplus.log

sleep 120

printf "$(date +%H:%M:%S_%d-%m-%Y) Stopping drivers\n" >> benchmark_medplus.log

if [[ $test_type == "native" ]]; then
    ./scripts/ros2-native-comp-record-stop.sh
fi

if [[ $test_type == "docker" ]]; then
    ./scripts/ros2-record-comp-stop.sh                         
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Recording stopped\n" >> benchmark_medplus.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-stop-native.sh &
  ./scripts/multisense-stop-native.sh &
  ./scripts/lidar-stop-native.sh &
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/docker-stop-all.sh &
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers stopped\n" >> benchmark_medplus.log

sleep 10

./scripts/tegrastats-stop.sh &
./scripts/pidstat-stop.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats stopped\n" >> benchmark_medplus.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Benchmark finished\n" >> benchmark_medplus.log

mv benchmark_medplus.log benchmark_medplus_$(date +%H:%M:%S_%d-%m-%Y).log

wait

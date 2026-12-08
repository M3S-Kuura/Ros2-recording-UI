#!/bin/bash
# med benchmark
# Runs drivers with recording

set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

touch benchmark_med.log

test_type="docker"

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting benchmark\n" >> benchmark_med.log

./scripts/tegrastats-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats started\n" >> benchmark_med.log

sleep 10

printf "$(date +%H:%M:%S_%d-%m-%Y) Starting drivers and recording\n" >> benchmark_med.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-start-native.sh &
  ./scripts/multisense-start-native.sh &
  ./scripts/lidar-start-native.sh &
  printf "native\n" >> benchmark_med.log
   
  sleep 10
  
  ./scripts/ros2-native-record-start.sh
  
  sleep 10
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/flir-driver-script.sh &
  ./scripts/multisense-driver-script.sh &
  ./scripts/lidar-driver-script.sh &
  printf "docker\n" >> benchmark_med.log
   
  sleep 10

  ./scripts/ros2-record-start.sh
  
  sleep 10
fi

# This is done separately to ensure that the processes have started
./scripts/pidstat-med-start.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers are up, benchmarking\n" >> benchmark_med.log

sleep 120

printf "$(date +%H:%M:%S_%d-%m-%Y) Stopping drivers\n" >> benchmark_med.log

if [[ $test_type == "native" ]]; then
    ./scripts/ros2-native-record-stop.sh
fi

if [[ $test_type == "docker" ]]; then
    ./scripts/ros2-record-stop.sh                         
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Recording stopped\n" >> benchmark_med.log

if [[ $test_type == "native" ]]; then
  ./scripts/flir-stop-native.sh &
  ./scripts/multisense-stop-native.sh &
  ./scripts/lidar-stop-native.sh &
fi

if [[ $test_type == "docker" ]]; then
  ./scripts/docker-stop-all.sh &
fi

printf "$(date +%H:%M:%S_%d-%m-%Y) Drivers stopped\n" >> benchmark_med.log

sleep 10

./scripts/tegrastats-stop.sh &
./scripts/pidstat-stop.sh &

printf "$(date +%H:%M:%S_%d-%m-%Y) Tegrastats stopped\n" >> benchmark_med.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Benchmark finished\n" >> benchmark_med.log

mv benchmark_med.log benchmark_med_$(date +%H:%M:%S_%d-%m-%Y).log

wait

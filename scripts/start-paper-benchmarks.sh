#!/bin/bash
# Starts runningg 30 benchmarks, with a pause between each to let the device cool down
set -e pipefail

source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

touch benchmark.log

printf "$(date +%H:%M:%S_%d-%m-%Y) Started benchmarking\n" >> benchmark.log

benchmark_type="native"
benchmark_count=31


# Either low, med, medplus or high
benchmark_level="medplus"

# Start benchmarking
printf "Type of benchmark: $benchmark_type $benchmark_level\n" >> benchmark.log
 
# Loops the benchmark script
for ((i = 1; i < $benchmark_count; i++)); do
printf "Benchmark count: $i\n" >> benchmark.log
./scripts/execute-$benchmark_level-benchmark.sh
printf "$(date +%H:%M:%S_%d-%m-%Y) waiting for 120 seconds...\n" >> benchmark.log
if [[ $i != $benchmark_count-1 ]]; then
  sleep 120
fi
done

printf "$(date +%H:%M:%S_%d-%m-%Y) Ran all benchmarks\n" >> benchmark.log

wait


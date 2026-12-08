#!/bin/bash
echo "start"

set -e pipefail

echo "2"
source ./config.env

# this is to avoid having everything print as stderr on UI side
exec 2>&1

touch benchmark.log

printf "this is a test\n" >> benchmark.log

# ./scripts/tegrastats-start.sh &

# printf "$(date +%H:%M:%S_%d-%m-%Y)\n" >> benchmark.log

wait


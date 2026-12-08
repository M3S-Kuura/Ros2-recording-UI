#!/bin/bash

set -e

source ./config.env

sshpass -p "$SSH_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 m3s@192.168.88.250 << 'EOF'

TEGRA_PID="$(pgrep -f "tegrastats")"
PIDSTAT_PID="$(pgrep -f "pidstat")"

kill -s SIGKILL $TEGRA_PID
kill -s SIGINT $PIDSTAT_PID

EOF

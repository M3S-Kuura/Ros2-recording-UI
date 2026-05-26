#!/bin/bash

set -eo pipefail

source ./config.env

PI_OFFSET=$(sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.247 "pmc -u -b 0 'GET CURRENT_DATA_SET' | grep offsetFromMaster | xargs")
NANO_OFFSET=$(sshpass -p "$SSH_ROOT_PASSWORD" ssh -o ConnectTimeout=10 root@192.168.88.248 "pmc -u -b 0 'GET CURRENT_DATA_SET' | grep offsetFromMaster | xargs")

echo "pi offset: '$PI_OFFSET'"
echo "nano offset: '$NANO_OFFSET'"

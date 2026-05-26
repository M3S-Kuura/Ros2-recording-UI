#!/bin/bash

set -e

source config.env

sshpass -p "$SSH_ROOT_PASSWORD" ssh -T -o LogLevel=ERROR -o ConnectTimeout=10 root@192.168.88.250 "nmcli radio wifi off"


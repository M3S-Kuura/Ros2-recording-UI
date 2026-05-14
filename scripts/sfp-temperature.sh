#!/bin/bash

set -e

# print error message and interrupt execution if config.env is not found
if ! [[ -f config.env ]]; then
	echo "config.env does not exist! Consult the README.txt for populating the file."
	exit 1
fi

source config.env

sshpass -p "$ROUTER_PASSWORD" ssh -o ConnectTimeout=10 admin@"$ROUTER_IP" interface ethernet monitor sfp-sfpplus1 once | grep sfp-temperature | xargs

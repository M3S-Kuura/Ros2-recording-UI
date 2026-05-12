#!/bin/bash

set -e pipefail

source config.env

sshpass -p $ROUTER_PASSWORD ssh admin@192.168.88.1 interface ethernet monitor sfp-sfpplus1 once | grep sfp-temperature

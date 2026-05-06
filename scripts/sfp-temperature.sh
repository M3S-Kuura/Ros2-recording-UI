#!/bin/bash

set -e pipefail

sshpass -f ./password.env ssh admin@192.168.88.1 interface ethernet monitor sfp-sfpplus1 once | grep sfp-temperature

#!/bin/bash

set -e pipefail

ROS_IMAGE="ros:jazzy-ros-core"

OUTPUT="$(docker images -q "$ROS_IMAGE")"

if [ -z "${OUTPUT}" ]; then
	docker pull "$ROS_IMAGE"
fi

docker run -e ROS_DOMAIN_ID=69 --network host ros:jazzy-ros-core bash -c "sleep 5 && ros2 topic list"

docker container prune -f > /dev/null 2>&1

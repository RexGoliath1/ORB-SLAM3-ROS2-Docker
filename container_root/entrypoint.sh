#!/bin/bash
set -e

# Extract ORB vocabulary if the tar hasn't been unpacked yet
VOCAB_DIR=/root/colcon_ws/src/ORB_SLAM3_ROS2/vocabulary
if [ -f "$VOCAB_DIR/ORBvoc.txt.tar.gz" ] && [ ! -f "$VOCAB_DIR/ORBvoc.txt" ]; then
    echo "Extracting ORB vocabulary..."
    tar -xf "$VOCAB_DIR/ORBvoc.txt.tar.gz" -C "$VOCAB_DIR"
fi

source /opt/ros/jazzy/setup.bash

exec "$@"

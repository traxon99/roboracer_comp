#!/bin/bash

TAG=${1:-2026-icra-practice}  # pass tag as arg, default to "latest"

xhost local:root
docker run \
  --name autodrive_roboracer_sim \
  --rm -it \
  --entrypoint /bin/bash \
  --network=host \
  --ipc=host \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  --env DISPLAY \
  --privileged \
  --gpus all \
  -v "$SSH_AUTH_SOCK":/ssh-agent \
  -e SSH_AUTH_SOCK=/ssh-agent \
  autodriveecosystem/autodrive_roboracer_sim:$TAG

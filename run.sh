#!/bin/sh -e

docker build -t discord .
docker run --rm -it \
  --name discord \
  --env DISPLAY \
  --env XAUTHORITY=/run/xauth \
  --volume $XAUTHORITY:/run/xauth:ro \
  --volume /tmp/.X11-unix:/tmp/.X11-unix:ro \
  --volume ./config:/home/raraph84/.config/discord \
  --shm-size=2g \
  --gpus all \
  discord

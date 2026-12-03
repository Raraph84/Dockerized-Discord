#!/bin/sh -e

docker build -t discord .
docker run --rm -it \
  --name discord \
  --env TZ=Europe/Paris \
  --env WAYLAND_DISPLAY \
  --env XDG_SESSION_TYPE=wayland \
  --env XDG_RUNTIME_DIR=/run/xdg-runtime \
  --env DBUS_SESSION_BUS_ADDRESS=unix:path=/run/xdg-runtime/bus \
  --volume /run/user/1000/wayland-0:/run/xdg-runtime/wayland-0:ro \
  --volume /run/user/1000/bus:/run/xdg-runtime/bus:ro \
  --volume /run/user/1000/pulse:/run/host-pulse:ro \
  --volume ~/.config/pulse/cookie:/home/user/.config/pulse/cookie:ro \
  --volume ~/.config/discord:/home/user/.config/discord \
  --volume /dev:/dev \
  --device-cgroup-rule='c 81:* rmw' \
  --shm-size=2g \
  --gpus all \
  discord

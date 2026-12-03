#!/bin/sh -e

docker build -t discord .
docker run --rm -it \
  --name discord \
  --env TZ=Europe/Paris \
  `# Mount Wayland session params` \
  --env WAYLAND_DISPLAY \
  --env XDG_SESSION_TYPE=wayland \
  --env XDG_RUNTIME_DIR=/run/xdg-runtime \
  --env DBUS_SESSION_BUS_ADDRESS=unix:path=/run/xdg-runtime/bus \
  --volume $XDG_RUNTIME_DIR/wayland-0:/run/xdg-runtime/wayland-0:ro \
  --volume $XDG_RUNTIME_DIR/bus:/run/xdg-runtime/bus:ro \
  `# Mount host PulseAudio for audio tunnels` \
  --volume $XDG_RUNTIME_DIR/pulse:/run/host-pulse:ro \
  --volume ~/.config/pulse/cookie:/home/user/.config/pulse/cookie:ro \
  `# Mount config to persist it` \
  --volume ~/.config/discord:/home/user/.config/discord \
  `# Mount /dev and add cgroup rules for camera devices` \
  --volume /dev:/dev \
  --device-cgroup-rule='c 81:* rmw' \
  `# Increase shared memory size and pass gpu to reduce interface lagginess` \
  --shm-size=2g \
  --gpus all \
  discord

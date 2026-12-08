#!/bin/sh -e

# Create Desktop entry
cat > ~/.local/share/applications/dockerized-discord.desktop <<EOF
[Desktop Entry]
Type=Application
Name=Dockerized Discord
Exec=sh -c "cd $(pwd) && ./run.sh"
EOF

# Initialize config directories for permissions
mkdir -p ~/.config/discord ~/.config/discord/Vencord

# Initialize xdg runtime dir for ipc
rm -rf $XDG_RUNTIME_DIR/xdg-runtime-discord $XDG_RUNTIME_DIR/discord-ipc-0
mkdir $XDG_RUNTIME_DIR/xdg-runtime-discord
ln -s $XDG_RUNTIME_DIR/xdg-runtime-discord/discord-ipc-0 $XDG_RUNTIME_DIR/discord-ipc-0

# Build image if it doesn't exist
if ! docker image inspect discord >/dev/null 2>&1; then
  docker build -t discord .
fi

docker run --rm -itd \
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
  --volume ~/.config/discord/Vencord:/home/user/.config/Vencord \
  `# Mount /dev and add cgroup rules for camera devices` \
  --volume /dev:/dev \
  --device-cgroup-rule='c 81:* rmw' \
  `# Mount xdg runtime dir to host for ipc` \
  --volume $XDG_RUNTIME_DIR/xdg-runtime-discord:/run/xdg-runtime \
  `# Increase shared memory size and pass gpu to reduce interface lagginess` \
  --shm-size=2g \
  --gpus all \
  discord

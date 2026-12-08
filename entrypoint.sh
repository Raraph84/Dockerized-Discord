#!/bin/sh

XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire pipewire &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire wireplumber &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire pipewire-pulse &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire PULSE_PROP_OVERRIDE="node.name='dockerized_discord_headphones'" pipewire -c ~/.config/pipewire/tunnels/headphones.conf &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire PULSE_PROP_OVERRIDE="node.name='dockerized_discord_microphone'" pipewire -c ~/.config/pipewire/tunnels/microphone.conf &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire PULSE_PROP_OVERRIDE="node.name='dockerized_discord_screenshare'" pipewire -c ~/.config/pipewire/tunnels/screenshare.conf &

export PULSE_SERVER=unix:/run/xdg-runtime-pipewire/pulse/native
exec discord --no-sandbox --ozone-platform=wayland --enable-blink-features=MiddleClickAutoscroll --start-minimized

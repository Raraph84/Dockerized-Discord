#!/bin/sh

XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire pipewire &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire wireplumber &
XDG_RUNTIME_DIR=/run/xdg-runtime-pipewire pipewire-pulse &
export PULSE_SERVER=unix:/run/xdg-runtime-pipewire/pulse/native

exec discord --no-sandbox --ozone-platform=wayland --enable-blink-features=MiddleClickAutoscroll --start-minimized

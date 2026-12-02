#!/bin/sh

mkdir -p $XDG_RUNTIME_DIR /tmp/container-runtime
XDG_RUNTIME_DIR=/tmp/container-runtime pipewire &
XDG_RUNTIME_DIR=/tmp/container-runtime wireplumber &
XDG_RUNTIME_DIR=/tmp/container-runtime pipewire-pulse &
export PULSE_SERVER=unix:/tmp/container-runtime/pulse/native

exec discord --no-sandbox --ozone-platform=wayland --enable-blink-features=MiddleClickAutoscroll

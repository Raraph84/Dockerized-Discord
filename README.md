# Discord Dockerized

Native Discord on Wayland, isolated in Docker.

## Prerequisites

- Docker
- Wayland session
- PipeWire / PulseAudio on the host
- NVIDIA GPU (optional, for `--gpus all`)

## Usage

```sh
./install.sh
./run.sh
```

The script builds the image and starts the container. Configuration is persisted in `~/.config/discord`.

## Features

- Native Wayland
- Audio via PipeWire tunnel to the host (headphones, microphone, screen sharing)
- Discord IPC (Rich Presence)
- Open links
- Camera access
- NVIDIA Hardware acceleration
- [Vencord](https://vencord.dev) support

## Vencord

While the container is running, install Vencord with:

```sh
docker exec -it discord sh -c "$(curl -sS https://vencord.dev/install.sh)"
```

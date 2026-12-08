#!/bin/sh -e

# Build image
docker build -t discord .

# Create Desktop entry
cat > ~/.local/share/applications/dockerized-discord.desktop <<EOF
[Desktop Entry]
Type=Application
Name=Dockerized Discord
Exec=sh -c "cd $(pwd) && ./run.sh"
EOF

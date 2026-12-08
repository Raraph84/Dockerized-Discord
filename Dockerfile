FROM debian:13

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates wget curl libglib2.0-bin \
    libgl1 libegl1 fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji fonts-noto-mono \
    pipewire pipewire-pulse wireplumber

RUN wget -O /tmp/discord.deb "https://discord.com/api/download?platform=linux&format=deb" && \
    apt-get install -y /tmp/discord.deb && rm /tmp/discord.deb

RUN useradd -m user && mkdir /run/xdg-runtime /run/xdg-runtime-pipewire && \
    chown user:user /run/xdg-runtime /run/xdg-runtime-pipewire
USER user

COPY xdg-open /usr/local/bin/xdg-open
COPY pipewire.conf /home/user/.config/pipewire/pipewire.conf.d/screenshare-void.conf
COPY tunnels /home/user/.config/pipewire/tunnels

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
CMD ["/usr/local/bin/entrypoint.sh"]

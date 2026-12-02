FROM debian:13

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates wget xdg-utils libgl1 libegl1 fonts-noto-color-emoji pipewire pipewire-pulse wireplumber

RUN wget -O /tmp/discord.deb "https://discord.com/api/download?platform=linux&format=deb" && \
    apt-get install -y /tmp/discord.deb && rm /tmp/discord.deb

RUN useradd -m raraph84
USER raraph84

COPY pipewire.conf /home/raraph84/.config/pipewire/pipewire.conf.d/discord-audio.conf

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
CMD ["/usr/local/bin/entrypoint.sh"]

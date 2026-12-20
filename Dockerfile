FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV NVIDIA_VISIBLE_DEVICES=all
ENV NVIDIA_DRIVER_CAPABILITIES=all
ENV DISPLAY=:1

LABEL org.opencontainers.image.source="https://github.com/namelyui/potato-cloud-worker"
LABEL org.opencontainers.image.description="Pre-baked public Ubuntu 22.04 GPU worker runtime for Potato Cloud Emulator"

RUN printf "force-unsafe-io\npath-exclude=/usr/share/doc/*\npath-exclude=/usr/share/man/*\npath-exclude=/usr/share/info/*\npath-exclude=/usr/share/locale/*\n" > /etc/dpkg/dpkg.cfg.d/99potato-fast && \
    dpkg --add-architecture i386 && \
    apt-get update -qq -o Acquire::Languages=none && \
    apt-get install -y -qq --no-install-recommends \
      ca-certificates curl gnupg procps \
      xvfb xdotool openbox ffmpeg x11-xserver-utils \
      pulseaudio pulseaudio-utils dbus-x11 \
      python3 python3-pip python3-tk \
      xterm unzip xclip \
      tint2 pcmanfm xdg-utils epiphany-browser \
      qemu-system-x86 qemu-system-gui qemu-utils libsdl2-2.0-0 \
      p7zip-full adb aria2 && \
    (apt-get install -y -qq --no-install-recommends wine64 wine32 || apt-get install -y -qq --no-install-recommends wine64) && \
    pip3 install --prefer-binary --no-cache-dir --quiet \
      aiohttp psutil requests aiortc av pillow numpy && \
    curl -fSL --retry 3 -m 45 -o /usr/local/bin/cloudflared \
      https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 && \
    chmod +x /usr/local/bin/cloudflared && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

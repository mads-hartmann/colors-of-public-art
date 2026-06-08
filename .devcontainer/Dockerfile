FROM mcr.microsoft.com/devcontainers/base:debian-10

RUN printf '%s\n' \
    'deb http://archive.debian.org/debian buster main' \
    'deb http://archive.debian.org/debian-security buster/updates main' \
    'deb http://archive.debian.org/debian buster-updates main' \
    > /etc/apt/sources.list \
  && apt-get -o Acquire::Check-Valid-Until=false update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    libjpeg-dev \
    make \
    python2.7 \
    python2.7-dev \
    virtualenv \
    zlib1g-dev \
  && rm -rf /var/lib/apt/lists/*

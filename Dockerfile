FROM debian:trixie-slim

ARG JANET_VERSION=1.43.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential curl ca-certificates \
    && curl -fsSL "https://github.com/janet-lang/janet/archive/refs/tags/v${JANET_VERSION}.tar.gz" | tar -xz -C /tmp \
    && make -C "/tmp/janet-${JANET_VERSION}" -j"$(nproc)" \
    && make -C "/tmp/janet-${JANET_VERSION}" install PREFIX=/usr/local \
    && ldconfig \
    && rm -rf "/tmp/janet-${JANET_VERSION}" \
    && apt-get purge -y --auto-remove build-essential curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

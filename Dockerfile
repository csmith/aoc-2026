FROM alpine:3.24

ARG JANET_VERSION=1.43.1

RUN apk add --no-cache --virtual .build-deps build-base curl \
    && curl -fsSL "https://github.com/janet-lang/janet/archive/refs/tags/v${JANET_VERSION}.tar.gz" | tar -xz -C /tmp \
    && make -C "/tmp/janet-${JANET_VERSION}" -j"$(nproc)" \
    && make -C "/tmp/janet-${JANET_VERSION}" install PREFIX=/usr/local \
    && rm -rf "/tmp/janet-${JANET_VERSION}" \
    && apk del .build-deps

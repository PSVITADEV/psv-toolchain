FROM alpine:latest

ENV PSVITADEV=/psvitadev
ENV PATH=$PATH:${PSVITADEV}/bin

RUN apk add --no-cache bash curl git gmp mpc1 mpfr4 make cmake pkgconf libarchive-tools gpgme && \
    ARCH="$(curl -sf https://psvitadev.github.io/psv-pacman/get-arch | env bash)" && \
    curl -sf "https://psvitadev.github.io/psv-pacman/${ARCH}/psvitadev.tar.gz" | tar -xz -f - -C "/" && \
    psv-pacman -Sy --noconfirm psv-toolchain && \
    mkdir -p /build && \
    adduser -D -h /build -s /bin/bash build && \
    chown -R build:build /build ${PSVITADEV}

USER build
WORKDIR /build

CMD ["bash"]
FROM alpine:latest

ENV PSVITADEV=/psvitadev
ENV PATH=$PATH:${PSVITADEV}/bin

RUN apk add --no-cache bash curl git gmp mpc1 mpfr4 make cmake pkgconf libarchive-tools gpgme sudo binutils fakeroot && \
    ARCH="$(curl -sf https://psvitadev.github.io/psv-pacman/get-arch | env bash)" && \
    curl -sf "https://psvitadev.github.io/psv-pacman/${ARCH}/psvitadev.tar.gz" | tar -xz -f - -C "/" && \
    psv-pacman -Sy --noconfirm psv-toolchain && \
    adduser -D -s /bin/bash build && \
    chown -R build:build ${PSVITADEV}

CMD ["bash"]
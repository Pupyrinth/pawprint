#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

wget https://pkg.noctalia.dev/deb/nickh-archive-keyring.deb
sudo dpkg -i nickh-archive-keyring.deb

wget -O /etc/apt/sources.list.d/noctalia-unstable.sources https://pkg.noctalia.dev/deb/noctalia-unstable.sources

# Sync repos again in case a mirror sync is in progress
pkgup

PACKAGES=(
    pipewire
    umbriel

    noctalia
)

pkgin "${PACKAGES[@]}"

# REMOVE_PACKAGES=(

# )

# pkgrm "${REMOVE_PACKAGES[@]}"

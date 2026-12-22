#!/usr/bin/env bash

set -ouex pipefail

# Sync repos again in case a mirror sync is in progress
apt update

PACKAGES=(
    kde-plasma-desktop
    dolphin
    konsole
    kate
    gwenview
    okular
    plasma-login-manager
    plasma-workspace-wallpapers
    ark
    plasma-widgets-addons
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"

REMOVE_PACKAGES=(
    konqueror
    kfind
    kwrite
)

DEBIAN_FRONTEND=noninteractive apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${REMOVE_PACKAGES[@]}"

systemctl enable plasmalogin

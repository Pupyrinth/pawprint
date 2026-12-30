#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

# Sync repos again in case a mirror sync is in progress
pkgup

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
    kcalc

    noctalia
)

pkgin "${PACKAGES[@]}"

REMOVE_PACKAGES=(
    konqueror
    kfind
    kwrite
    plasma-browser-integration
)

pkgrm "${REMOVE_PACKAGES[@]}"

systemctl enable plasmalogin

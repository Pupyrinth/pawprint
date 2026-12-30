#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

# Sync repos again in case a mirror sync is in progress
pkgup

PACKAGES=(
    pika-kde-desktop
    dolphin
    konsole
    kate
    gwenview
    okular
    # plasma-login-manager
    sddm
    sddm-theme-breeze
    plasma-workspace-wallpapers
    ark
    plasma-widgets-addons
    kcalc
    merkuro
)

pkgin "${PACKAGES[@]}"

REMOVE_PACKAGES=(
    konqueror
    kfind
    kwrite
    plasma-browser-integration
)

pkgrm "${REMOVE_PACKAGES[@]}"

# systemctl enable plasmalogin
systemctl enable sddm

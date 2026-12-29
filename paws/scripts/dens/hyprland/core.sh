#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

# Sync repos again in case a mirror sync is in progress
pkgup

PACKAGES=(
    hyprland
    pipewire
    xdg-desktop-portal-hyprland
    hyprpolkitagent
    qt6-wayland
    hyprland-guiutils

    noctalia
    gnome-keyring
    libsecret
    seahorse
)

pkgin "${PACKAGES[@]}"

# REMOVE_PACKAGES=(

# )

# pkgrm "${REMOVE_PACKAGES[@]}"

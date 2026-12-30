#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

PKGS=(
    linux-image-generic
    linux-headers-generic
    firmware-linux
    firmware-linux-nonfree
    firmware-misc-nonfree
    firmware-realtek
    firmware-iwlwifi
    firmware-atheros
    firmware-amd-graphics
    intel-microcode
    amd64-microcode
)

pkgin "${PKGS[@]}"
pkgclean
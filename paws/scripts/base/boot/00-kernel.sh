#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

PKGS=(
    kmod
    kernel-pika
    firmware-linux-free
    dracut
    # linux-image-generic
    # linux-headers-generic
    # firmware-linux
    # firmware-linux-nonfree
    firmware-misc-nonfree
    firmware-realtek
    firmware-iwlwifi
    firmware-atheros
    firmware-amd-graphics
    intel-microcode
    amd64-microcode
)

pkgin "${PKGS[@]}"

KERNEL_VERSION=$(ls /usr/lib/modules | grep "\-pikaos" | sed 's/-pikaos//g')

mkdir -pv "/usr/lib/modules/$KERNEL_VERSION-pikaos"
cp -v "/boot/vmlinuz-$KERNEL_VERSION-pikaos" "/usr/lib/modules/$KERNEL_VERSION-pikaos/vmlinuz"

pkgclean
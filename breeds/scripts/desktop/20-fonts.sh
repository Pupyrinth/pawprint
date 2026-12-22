#!/usr/bin/env bash

set -ouex pipefail

FONTS=(
    fonts-noto-*
    fonts-jetbrains-mono
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${FONTS[@]}"

NERD_FONTS=(
    FiraCode
    Monofur
    NerdFontsSymbolsOnly
    JetBrainsMono
)

for font in "${NERD_FONTS[@]}"; do
    wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/"${font}".tar.xz -P /tmp
    mkdir -pv /usr/share/fonts/"${font}"
    tar -xvf /tmp/"${font}".tar.xz -C /usr/share/fonts/"${font}"
done
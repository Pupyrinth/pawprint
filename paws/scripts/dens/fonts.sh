#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

FONTS=(
    fonts-noto-cjk
    fonts-noto-cjk-extra
    fonts-noto-color-emoji
    fonts-noto-core
    fonts-noto-extra
    fonts-noto-ui-extra
    fonts-noto-mono
    fonts-noto-ui-core
    fonts-jetbrains-mono
)

pkgin "${FONTS[@]}"

NERD_FONTS=(
    FiraCode
    Monofur
    NerdFontsSymbolsOnly
    JetBrainsMono
)

# LATEST_VERSION=$(curl -s https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest | jq -r .tag_name)
LATEST_VERSION=v3.5.1

for font in "${NERD_FONTS[@]}"; do
    wget https://github.com/ryanoasis/nerd-fonts/releases/download/"${LATEST_VERSION}"/"${font}".tar.xz -P /tmp
    mkdir -pv /usr/share/fonts/"${font}"
    tar -xvf /tmp/"${font}".tar.xz -C /usr/share/fonts/"${font}"
done
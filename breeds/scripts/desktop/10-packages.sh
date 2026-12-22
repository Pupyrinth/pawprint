#!/usr/bin/env bash

set -ouex pipefail

if dpkg -s firefox-esr &>/dev/null; then
    DEBIAN_FRONTEND=noninteractive apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y firefox-esr
fi

# Ghostty
source /etc/os-release
GHOSTTY_URL=$(curl -s https://api.github.com/repos/mkasberg/ghostty-ubuntu/releases/latest | grep -oP "https://github.com/mkasberg/ghostty-ubuntu/releases/download/[^\\s/]+/ghostty_[^\\s/_]+_amd64_${VERSION_CODENAME}.deb")

wget "$GHOSTTY_URL" -P /tmp 

wget https://github.com/Vencord/Vesktop/releases/download/v1.7.2/vesktop_1.7.2_amd64.deb -P /tmp

PACKAGES=(
    steam
    virt-manager
    qemu-system
    kitty
    firefox
    /tmp/vesktop_1.7.2_amd64.deb
    /tmp/ghostty*
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"

systemctl enable libvirtd

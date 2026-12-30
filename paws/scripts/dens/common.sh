#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

if dpkg -s firefox-esr &>/dev/null; then
    pkgpurge firefox-esr
fi

# Ghostty
source /etc/os-release
# GHOSTTY_URL=$(curl -s https://api.github.com/repos/mkasberg/ghostty-ubuntu/releases/latest | grep -oP "https://github.com/mkasberg/ghostty-ubuntu/releases/download/[^\\s/]+/ghostty_[^\\s/_]+_amd64_${VERSION_CODENAME}.deb")
# GHOSTTY_URL=$(curl -s https://api.github.com/repos/mkasberg/ghostty-ubuntu/releases/latest | grep -oP "https://github.com/mkasberg/ghostty-ubuntu/releases/download/[^\\s/]+/ghostty_[^\\s/_]+_amd64_1.4.0-0-ppa2.deb")

# wget "$GHOSTTY_URL" -P /tmp 

mkdir -pv /usr/share/desktop-directories

# VESKTOP_LATEST_VERSION=$(curl -s https://api.github.com/repos/Vencord/Vesktop/releases/latest | jq -r .tag_name | sed 's/v//g')
# VESKTOP_LATEST_VERSION=$(resolve_latest_version_gh "Vencord/Vesktop" "1.7.3" | sed 's/v//g')
# wget https://github.com/Vencord/Vesktop/releases/download/v"${VESKTOP_LATEST_VERSION}"/vesktop_"${VESKTOP_LATEST_VERSION}"_amd64.deb -P /tmp

wget -O /tmp/vesktop.deb https://vencord.dev/download/vesktop/amd64/deb

# CODIUM_LATEST_VERSION=$(curl -s https://api.github.com/repos/VSCodium/vscodium/releases/latest | jq -r .tag_name)
# CODIUM_LATEST_VERSION=$(resolve_latest_version_gh "VSCodium/vscodium" "1.143.17232")
CODIUM_LATEST_VERSION=1.143.17232
wget https://github.com/VSCodium/vscodium/releases/download/"${CODIUM_LATEST_VERSION}"/codium_"${CODIUM_LATEST_VERSION}"_amd64.deb -P /tmp

# MCASELECTOR_LATEST_VERSION=$(curl -s https://api.github.com/repos/Querz/mcaselector/releases/latest | jq -r .tag_name)
# MCASELECTOR_LATEST_VERSION=$(resolve_latest_version_gh "Querz/mcaselector" "2.9")
MCASELECTOR_LATEST_VERSION=2.9
wget https://github.com/Querz/mcaselector/releases/download/"${MCASELECTOR_LATEST_VERSION}"/mcaselector-"${MCASELECTOR_LATEST_VERSION}"-x64.deb -P /tmp

PACKAGES=(
    steam
    virt-manager
    qemu-system
    kitty
    ghostty
    firefox
    # /tmp/vesktop_"${VESKTOP_LATEST_VERSION}"_amd64.deb
    /tmp/vesktop.deb
    # /tmp/ghostty*

    gimp
    gnome-disk-utility
    godot
    libreoffice
    vlc
    vorta
    fluxer
    mullvad-vpn
    /tmp/codium_"${CODIUM_LATEST_VERSION}"_amd64.deb
    /tmp/mcaselector-"${MCASELECTOR_LATEST_VERSION}"-x64.deb
    bazaar
    flatseal
    filelight
)

pkgin "${PACKAGES[@]}"

systemctl enable libvirtd

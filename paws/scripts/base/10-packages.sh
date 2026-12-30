#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

CORE_PKGS=(
    bootc
    pika-baseos
    btrfs-progs
    bubblewrap
    dosfstools
    e2fsprogs
    fdisk
    libnss-resolve
    libnss-myhostname
    openssh-server
    skopeo
    podman
    systemd
    systemd-boot
    systemd-boot-tools
    systemd-resolved
    xfsprogs
    libostree-dev
    sudo
    network-manager
    flatpak
    jq
    yq
    ostree
    locales-all
    locales
    vim
    curl
    gpg
    just
    dialog
    uupd
    plymouth
    plymouth-themes

    openjdk-25-jdk
    openjdk-25-jre
    python3
    python3-pip
    pipx
    nodejs
    npm
    mpv
    zsh
)

pkgin "${CORE_PKGS[@]}"

PKGS=(
    fastfetch
    eza
    bat
    btop
    htop
    wget
    distrobox
    zoxide
    fd-find

    fzf
    gamemode
    git
    gh
    alsa-utils
    cifs-utils
)

pkgin "${PKGS[@]}"

echo "Installing Pacstall."

echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"
pacstall -A "https://gitlab.com/Alxhr0/comet"

DEBIAN_FRONTEND=noninteractive PACSTALL_DOWNLOADER=wget pacstall --quiet --nosandbox --disable-prompts -I hourglass hyfetch

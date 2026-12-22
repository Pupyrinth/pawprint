#!/usr/bin/env bash

set -ouex pipefail

sed -i -E '/^Components:/{/contrib/!s/$/ contrib non-free non-free-firmware/}' /etc/apt/sources.list.d/debian.sources

dpkg --add-architecture i386

apt update

DEBIAN_FRONTEND=noninteractive apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y curl wget gpg
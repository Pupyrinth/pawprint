#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

# sed -i -E '/^Components:/{/contrib/!s/$/ contrib non-free non-free-firmware/}' /etc/apt/sources.list.d/debian.sources

dpkg --add-architecture i386

pkgup

pkgin curl wget gpg

install -d -m 0755 /etc/apt/keyrings

curl -fsSL https://edward.tarxz.zip/gems/repo.gpg | gpg --dearmor -o /etc/apt/keyrings/gems.gpg
echo "deb [signed-by=/etc/apt/keyrings/gems.gpg arch=amd64] https://edward.tarxz.zip/gems sid main" | tee /etc/apt/sources.list.d/gems.list

curl -fsSL -o /etc/apt/keyrings/fluxer-archive-keyring.gpg https://pkgs.fluxer.com/keys/fluxer-archive-keyring.gpg
curl -fsSL -o /etc/apt/sources.list.d/fluxer.sources https://pkgs.fluxer.com/deb/fluxer.sources

curl -fsSL -o /usr/share/keyrings/mullvad-keyring.asc https://repository.mullvad.net/deb/mullvad-keyring.asc
echo "deb [signed-by=/usr/share/keyrings/mullvad-keyring.asc arch=$( dpkg --print-architecture )] https://repository.mullvad.net/deb/stable stable main" | tee /etc/apt/sources.list.d/mullvad.list

pkgup
pkgupg
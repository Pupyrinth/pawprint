#!/usr/bin/env bash

set -ouex pipefail

systemctl enable NetworkManager setup-nix uupd.timer flatpak-manager

systemctl disable sshd

systemctl mask libvirtd-tls.socket libvirtd-tcp.socket
systemctl mask systemd-firstboot.service systemd-networkd
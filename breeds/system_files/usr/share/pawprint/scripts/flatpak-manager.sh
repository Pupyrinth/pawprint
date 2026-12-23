#!/usr/bin/env bash

set -ouex pipefail

LIST="${1:=/usr/share/pawprint/flatpak-apps.list}"
FAILED=0

flatpak remote-add --system --if-not-exists flathub /etc/flatpak/remotes.d/flathub.flatpakrepo

while IFS= read -r LINE || [[ -n $LINE ]]; do
    LINE=${LINE%%#*}
    read -r -a WORDS <<< "${LINE//$'\r'/}"
    (( ${#WORDS[@]} )) || continue
    APP=${WORDS[-1]}
    flatpak install --system --noninteractive --or-update flathub "$APP" </dev/null || FAILED=1
done < "$LIST"

exit "$FAILED"
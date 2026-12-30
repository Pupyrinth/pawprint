#!/usr/bin/env bash

pkgin() {
    packages=("$@")

    DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -o Dpkg::Options::="--force-overwrite" -o Dpkg::Options::="--force-confnew" -y --allow-downgrades "${packages[@]}"
}

pkgrm() {
    packages=("$@")
    
    DEBIAN_FRONTEND=noninteractive apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${packages[@]}"
}

pkgarm() {
   DEBIAN_FRONTEND=noninteractive apt autoremove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

pkgpurge() {
    packages=("$@")
    
    DEBIAN_FRONTEND=noninteractive apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${packages[@]}"
}

pkgup() {
    apt update
}

pkgupg() {    
    DEBIAN_FRONTEND=noninteractive apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -o Dpkg::Options::="--force-overwrite" -o Dpkg::Options::="--force-confnew" -y
}

pkgclean() {
    apt clean -y
}

function resolve_latest_version_gh() {
    local repo=$1
    local fallback_version=$2

    local url="https://api.github.com/repos/${repo}/releases/latest"
    local version=""

    for attempt in {0..4}; do
        version=$(curl -s "${url}" | jq -r .tag_name)

        while [[ "${version}" == "null" ]]; do
            attempt=$((attempt+1))
            echo "Failed to get version..."
            echo "Trying again.. ($attempt/3)"
            version=$(curl -s "${url}" | jq -r .tag_name)

            if (( $attempt >= 3 )); then
                version=$fallback_version
                break
            fi
            
        done

        echo "${version}"
        break
    done
}

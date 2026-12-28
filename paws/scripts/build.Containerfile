FROM docker.io/library/debian:unstable AS base

COPY paws/scripts/assets/package.sh /tmp/scripts/assets/package.sh

COPY paws/scripts/base/00-files.sh /tmp/scripts/base/00-files.sh
RUN --mount=type=bind,from=ctx,source=/paws,target=/ctx/paws \
    bash /tmp/scripts/base/00-files.sh

COPY paws/scripts/base/00-repos.sh /tmp/scripts/base/00-repos.sh
RUN bash /tmp/scripts/base/00-repos.sh

COPY paws/scripts/base/boot/00-kernel.sh /tmp/scripts/base/boot/00-kernel.sh
RUN bash /tmp/scripts/base/boot/00-kernel.sh

COPY paws/scripts/base/10-packages.sh /tmp/scripts/base/10-packages.sh
RUN bash /tmp/scripts/base/10-packages.sh

COPY paws/system_files/ /
COPY paws/scripts/base/20-services.sh /tmp/scripts/base/20-services.sh
RUN bash /tmp/scripts/base/20-services.sh

COPY paws/scripts/dens/common.sh /tmp/scripts/dens/common.sh
RUN bash /tmp/scripts/dens/common.sh

COPY paws/scripts/dens/fonts.sh /tmp/scripts/dens/fonts.sh
RUN bash /tmp/scripts/dens/fonts.sh

COPY paws/scripts/dens/kde/core.sh /tmp/scripts/dens/kde/core.sh
RUN bash /tmp/scripts/dens/kde/core.sh

# COPY paws/scripts/dens/hyprland/core.sh /tmp/scripts/dens/hyprland/core.sh
# RUN bash /tmp/scripts/dens/hyprland/core.sh

# COPY paws/scripts/dens/umbriel/core.sh /tmp/scripts/dens/umbriel/core.sh
# RUN bash /tmp/scripts/dens/umbriel/core.sh

COPY paws/scripts/dens/sway/core.sh /tmp/scripts/dens/sway/core.sh
RUN bash /tmp/scripts/dens/sway/core.sh

COPY paws/scripts/base/boot/10-initramfs.sh /tmp/scripts/base/boot/10-initramfs.sh
RUN bash /tmp/scripts/base/boot/10-initramfs.sh

COPY paws/scripts/final/clean.sh /tmp/scripts/final/clean.sh
RUN bash /tmp/scripts/final/clean.sh

COPY paws/scripts/final/00-rootfs.sh /tmp/scripts/final/00-rootfs.sh
RUN bash /tmp/scripts/final/00-rootfs.sh

COPY paws/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
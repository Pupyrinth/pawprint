FROM docker.io/library/debian:unstable AS base

COPY breeds/scripts/base/00-files.sh /tmp/scripts/base/00-files.sh
RUN --mount=type=bind,from=ctx,source=/breeds,target=/ctx/breeds \
    bash /tmp/scripts/base/00-files.sh

COPY breeds/scripts/base/00-repos.sh /tmp/scripts/base/00-repos.sh
RUN bash /tmp/scripts/base/00-repos.sh

COPY breeds/scripts/bootstrap/00-bootc.sh /tmp/scripts/bootstrap/00-bootc.sh
RUN bash /tmp/scripts/bootstrap/00-bootc.sh


COPY breeds/scripts/base/boot/00-kernel.sh /tmp/scripts/base/boot/00-kernel.sh
RUN bash /tmp/scripts/base/boot/00-kernel.sh

# COPY breeds/scripts/base/drivers/nvidia.sh /tmp/scripts/base/drivers/nvidia.sh
# RUN bash /tmp/scripts/base/drivers/nvidia.sh

COPY breeds/scripts/base/drivers/external.sh /tmp/scripts/base/drivers/external.sh
RUN bash /tmp/scripts/base/drivers/external.sh

COPY breeds/scripts/base/10-packages.sh /tmp/scripts/base/10-packages.sh
RUN bash /tmp/scripts/base/10-packages.sh

COPY breeds/system_files/ /
COPY breeds/scripts/base/20-services.sh /tmp/scripts/base/20-services.sh
RUN bash /tmp/scripts/base/20-services.sh

COPY breeds/scripts/desktop/00-core.sh /tmp/scripts/desktop/00-core.sh
RUN bash /tmp/scripts/desktop/00-core.sh

COPY breeds/scripts/desktop/10-packages.sh /tmp/scripts/desktop/10-packages.sh
RUN bash /tmp/scripts/desktop/10-packages.sh

COPY breeds/scripts/desktop/20-fonts.sh /tmp/scripts/desktop/20-fonts.sh
RUN bash /tmp/scripts/desktop/20-fonts.sh

COPY breeds/scripts/base/boot/10-initramfs.sh /tmp/scripts/base/boot/10-initramfs.sh
RUN bash /tmp/scripts/base/boot/10-initramfs.sh

COPY breeds/scripts/final/clean.sh /tmp/scripts/final/clean.sh
RUN bash /tmp/scripts/final/clean.sh

COPY breeds/scripts/final/00-rootfs.sh /tmp/scripts/final/00-rootfs.sh
RUN bash /tmp/scripts/final/00-rootfs.sh

COPY breeds/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
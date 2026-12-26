#!/usr/bin/env bash
# Nova Linux Archiso profile metadata.
iso_name="nova-linux"
iso_label="NOVA_LINUX"
iso_publisher="Nova Linux Project"
iso_application="Nova Linux Live ISO"
iso_version="0.1.0"
install_dir="nova"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
arch="x86_64"
pacman_conf="pacman.conf"

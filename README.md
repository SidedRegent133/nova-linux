# Nova Linux

**Nova Linux** is a personal Arch Linux remix project with a futuristic/gaming direction and KDE Plasma desktop.

This first milestone is a **live ISO profile starter** built on Archiso's official `releng` profile. It is not yet a complete installer or a fully branded desktop environment.

## Included in this starter

- Arch Linux + KDE Plasma desktop packages
- Gaming-oriented utilities: GameMode, MangoHud and Gamescope
- Common desktop tools and graphics support
- Nova identity files (`os-release`, issue banner and MOTD)
- A dark KDE color scheme seed for newly created user accounts
- A build script that starts from the installed Archiso `releng` profile

## Build requirements

- An up-to-date **Arch Linux** build machine (or Arch Linux VM)
- Internet connection
- At least 30 GB free disk space recommended
- `sudo` access to install `archiso`
- Enough RAM and disk space to build and test a desktop ISO

Do not run the build on a production machine if you are unfamiliar with Arch package management. The build script installs only the `archiso` package through `pacman`; it does not repartition disks or install Nova onto your computer.

## Build the ISO

From this project directory on Arch Linux:

```bash
chmod +x build.sh
./build.sh
```

The script copies `/usr/share/archiso/configs/releng` into `.build/profile`, overlays Nova's package list and branding files, then runs `mkarchiso`.

The resulting ISO will be placed in `out/`.

## Test safely

First boot the ISO in a virtual machine (for example, QEMU/KVM or VirtualBox). Do not install it onto your main computer until the live environment has been tested and you have backups.

## Project layout

```text
nova-linux/
├── README.md
├── build.sh
├── packages.x86_64
├── profile/
│   ├── profiledef.sh
│   └── airootfs/
│       ├── etc/
│       │   ├── issue
│       │   ├── motd
│       │   ├── os-release
│       │   └── skel/.config/kdeglobals
│       └── usr/share/nova/
│           └── release
└── .gitignore
```

## Next milestones

1. Build and boot the first ISO in a VM.
2. Confirm networking, audio, graphics and Plasma session startup.
3. Add a proper Nova Plasma global theme, wallpaper, SDDM theme and icons.
4. Decide on an installer approach and create a safe guided installation workflow.
5. Add release signing, checksums and reproducible-build notes.

## Notes

- Package availability can change in Arch's rolling repositories. If a package is unavailable, remove or replace it in `packages.x86_64`.
- This starter intentionally avoids proprietary driver assumptions. GPU-specific tuning should be handled after testing on the target hardware.
- Nova Linux is an independent personal project and is not an official Arch Linux release.

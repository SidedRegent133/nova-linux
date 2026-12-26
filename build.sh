#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ARCHISO_RELENG="/usr/share/archiso/configs/releng"
BUILD_DIR="${PROJECT_DIR}/.build"
PROFILE_DIR="${BUILD_DIR}/profile"
WORK_DIR="${BUILD_DIR}/work"
OUT_DIR="${PROJECT_DIR}/out"

if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "Nova Linux starter currently targets x86_64." >&2
  exit 1
fi

if ! command -v pacman >/dev/null 2>&1; then
  echo "Build this project on Arch Linux." >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "Installing archiso..."
  sudo pacman -S --needed archiso
fi

if [[ ! -d "${ARCHISO_RELENG}" ]]; then
  echo "Could not find ${ARCHISO_RELENG}. Check that archiso is installed." >&2
  exit 1
fi

mkdir -p "${BUILD_DIR}" "${OUT_DIR}"
rm -rf "${PROFILE_DIR}"
cp -a "${ARCHISO_RELENG}" "${PROFILE_DIR}"

# Keep the upstream releng bootloader configuration; replace its package list
# with Nova's selected packages and overlay Nova's filesystem customizations.
cp "${PROJECT_DIR}/packages.x86_64" "${PROFILE_DIR}/packages.x86_64"
cp "${PROJECT_DIR}/profile/profiledef.sh" "${PROFILE_DIR}/profiledef.sh"
cp -a "${PROJECT_DIR}/profile/airootfs/." "${PROFILE_DIR}/airootfs/"

echo "Building Nova Linux ISO..."
sudo mkarchiso -v -w "${WORK_DIR}" -o "${OUT_DIR}" "${PROFILE_DIR}"

echo
echo "Build finished. ISO output:"
find "${OUT_DIR}" -maxdepth 1 -type f -name '*.iso' -print

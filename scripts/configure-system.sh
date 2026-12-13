#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
PACKAGE_FILE="${REPO_ROOT}/config/packages/minimal.txt"

log() { printf '[ChockUbuntu] %s\\n' "$*"; }
die() { printf '[ChockUbuntu] ERROR: %s\\n' "$*" >&2; exit 1; }

[[ "${EUID}" -eq 0 ]] || die "Run this script with sudo or as root."
[[ -r /etc/os-release ]] || die "Cannot identify the operating system."
# shellcheck source=/dev/null
. /etc/os-release
[[ "${ID:-}" == "ubuntu" && "${VERSION_ID:-}" == "24.04" ]] || die "Ubuntu 24.04 is required."
[[ -r "${PACKAGE_FILE}" ]] || die "Package list not found: ${PACKAGE_FILE}"

export DEBIAN_FRONTEND=noninteractive
log "Refreshing APT indexes..."
apt-get update

mapfile -t packages < <(sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "${PACKAGE_FILE}")
(("${#packages[@]}" > 0)) || die "Package list is empty."

log "Installing ChockUbuntu XFCE packages..."
apt-get install -y --no-install-recommends "${packages[@]}"

log "Enabling desktop and network services when available..."
systemctl enable NetworkManager.service 2>/dev/null || true
systemctl enable lightdm.service 2>/dev/null || true

log "Configuration complete. No disk partitioning or OS installation was performed."

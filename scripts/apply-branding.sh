#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BRANDING_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)/branding"

log() { printf '[ChockUbuntu] %s\\n' "$*"; }

[[ "${EUID}" -eq 0 ]] || { echo "Run with sudo or as root." >&2; exit 1; }
[[ -d "${BRANDING_DIR}" ]] || { echo "Branding directory missing." >&2; exit 1; }

if compgen -G "${BRANDING_DIR}/wallpapers/*" > /dev/null; then
  install -d -m 0755 /usr/share/backgrounds/chockubuntu
  find "${BRANDING_DIR}/wallpapers" -maxdepth 1 -type f -exec install -m 0644 -t /usr/share/backgrounds/chockubuntu {} +
  log "Installed wallpaper assets."
else
  log "No wallpaper assets yet."
fi

if compgen -G "${BRANDING_DIR}/icons/*" > /dev/null; then
  install -d -m 0755 /usr/local/share/chockubuntu/icons
  cp -a "${BRANDING_DIR}/icons/." /usr/local/share/chockubuntu/icons/
fi

if compgen -G "${BRANDING_DIR}/themes/*" > /dev/null; then
  install -d -m 0755 /usr/local/share/chockubuntu/themes
  cp -a "${BRANDING_DIR}/themes/." /usr/local/share/chockubuntu/themes/
fi

log "Branding deployment finished."

#!/usr/bin/env bash
# Agrega core_repo a un sistema Arch Linux. Ejecutar con sudo.
set -euo pipefail

FPR=92696E3480C588AA04FEF7DBD7BF0FF5DE135DDD
KEY_URL=https://github.com/archlatam/sourcecorearch-keyring/raw/main/sourcecorearch.gpg

((EUID == 0)) || {
  echo "Ejecutalo con sudo" >&2
  exit 1
}

key=$(mktemp)
trap 'rm -f "$key"' EXIT
curl -fsSL "$KEY_URL" -o "$key"

got=$(gpg --show-keys --with-colons "$key" | awk -F: '$1 == "fpr" {print $10; exit}')
[[ $got == "$FPR" ]] || {
  echo "La huella de la clave no coincide" >&2
  exit 1
}

pacman-key --add "$key"
pacman-key --lsign-key "$FPR"

if ! grep -q '^\[core_repo\]' /etc/pacman.conf; then
  cat >>/etc/pacman.conf <<'EOF'

[core_repo]
SigLevel = PackageRequired DatabaseRequired TrustedOnly
Server = https://pub-04b3c5b42a064156917ed392b1f1d587.r2.dev/core_repo/$arch
EOF
fi

pacman -Syu sourcecorearch-keyring

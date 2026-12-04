#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ln -sfn "$DIR" ~/.dotfiles

if [[ "${1:-}" == "update" ]]; then
  nix flake update --flake ~/.dotfiles
fi

exec sudo darwin-rebuild switch --flake ~/.dotfiles#mac

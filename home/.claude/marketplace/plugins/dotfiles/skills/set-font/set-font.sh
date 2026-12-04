#!/usr/bin/env bash
# Switch the workspace font everywhere it is configured in ~/.dotfiles.
#
#   set-font.sh "Fira Code"     # resolves to "FiraCode Nerd Font" when installed
#   set-font.sh --current       # print the font each app uses now
#
# nvim, fish (tide), tmux and lazygit render inside the terminal, so they follow
# the Ghostty / WezTerm font. A Nerd Font variant is preferred so their icons work.
set -euo pipefail

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"
CFG="$DOTFILES/home/.config"
GHOSTTY_CONF="$CFG/ghostty/config"
WEZTERM_CONF="$CFG/wezterm/wezterm.lua"
SKETCHYBAR_CONF="$CFG/sketchybar/sketchybarrc"
GHOSTTY_BIN="/Applications/Ghostty.app/Contents/MacOS/ghostty"

die() { echo "ERROR: $*" >&2; exit 1; }

current() {
  printf 'ghostty:    %s\n' "$(sed -n 's/^font-family *= *"\{0,1\}\([^"]*\)"\{0,1\}$/\1/p' "$GHOSTTY_CONF")"
  printf 'wezterm:    %s\n' "$(sed -n 's/^local FONT = "\(.*\)"$/\1/p' "$WEZTERM_CONF")"
  printf 'sketchybar: %s\n' "$(grep -o '\(icon\|label\)\.font="[^:]*' "$SKETCHYBAR_CONF" | sort -u | sed 's/\.font="/ = /' | paste -sd ',' - | sed 's/,/, /g')"
}

# A family is installed if CoreText (what the terminals use) or fontconfig knows it.
font_exists() {
  local family="$1"
  if [[ -x "$GHOSTTY_BIN" ]] && "$GHOSTTY_BIN" +list-fonts --family="$family" 2>/dev/null | grep -qxF "$family"; then
    return 0
  fi
  command -v fc-list >/dev/null && fc-list : family 2>/dev/null | tr ',' '\n' | grep -qxF "$family"
}

resolve_font() {
  local input="$1" nospace="${1// /}"
  local candidates=()
  if [[ "$input" == *"Nerd Font"* || "$input" == *" NF"* ]]; then
    candidates=("$input")
  else
    # Nerd Font first: nvim, tide and eza need its glyphs.
    candidates=("$nospace Nerd Font" "$input Nerd Font" "$nospace Nerd Font Mono" "$input Nerd Font Mono" "$input")
  fi
  local c
  for c in "${candidates[@]}"; do
    if font_exists "$c"; then echo "$c"; return 0; fi
  done
  return 1
}

[[ $# -ge 1 ]] || die "usage: set-font.sh \"<font family>\" | --current"
if [[ "$1" == "--current" ]]; then current; exit 0; fi

INPUT="$*"
FONT="$(resolve_font "$INPUT")" || die "font \"$INPUT\" is not installed. Declare it in home.nix (e.g. pkgs.nerd-fonts.<name>) and run ./rebuild.sh, then retry."
[[ "$FONT" == *"Nerd Font"* || "$FONT" == *" NF"* ]] || echo "WARNING: \"$FONT\" is not a Nerd Font; icons in nvim/tide/eza/sketchybar may be missing." >&2

export FONT
# perl -i edits in place identically on macOS and Linux; \Q..\E keeps the name literal.
perl -i -pe 's/^font-family\s*=.*$/font-family = "$ENV{FONT}"/' "$GHOSTTY_CONF"
perl -i -pe 's/^local FONT = ".*"$/local FONT = "$ENV{FONT}"/' "$WEZTERM_CONF"
perl -i -pe 's/((?:icon|label)\.font=")[^:"]*/$1$ENV{FONT}/g' "$SKETCHYBAR_CONF"

grep -qxF "font-family = \"$FONT\"" "$GHOSTTY_CONF" || die "ghostty config has no font-family line to update"
grep -qxF "local FONT = \"$FONT\"" "$WEZTERM_CONF" || die "wezterm.lua has no 'local FONT' line to update"

# Reload what can be reloaded live. WezTerm watches its config file on its own.
# -a: macOS pkill skips ancestor processes, and Ghostty is usually ours.
pkill -USR2 -a -x ghostty 2>/dev/null && echo "reloaded: ghostty" || true
if command -v sketchybar >/dev/null && pgrep -x sketchybar >/dev/null; then
  sketchybar --reload && echo "reloaded: sketchybar"
fi

echo "font set to \"$FONT\""
current

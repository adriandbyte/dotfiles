---
name: set-font
description: Switch the workspace font everywhere it is configured (Ghostty, WezTerm, SketchyBar, and through the terminal nvim, fish/tide, tmux and lazygit). Takes the font family name as argument, e.g. /dotfiles:set-font Fira Code. Use when asked to change, switch or try a font in the terminal or editor setup.
argument-hint: "<font family>"
allowed-tools: Bash(bash ~/.dotfiles/home/.claude/marketplace/plugins/dotfiles/skills/set-font/set-font.sh:*)
---

# Set the workspace font

Requested font: `$ARGUMENTS`

Current fonts: !`bash ~/.dotfiles/home/.claude/marketplace/plugins/dotfiles/skills/set-font/set-font.sh --current`

## Steps

1. If no font was requested, show the current fonts above and ask which family to use.
2. Run:
   ```
   bash ~/.dotfiles/home/.claude/marketplace/plugins/dotfiles/skills/set-font/set-font.sh "<font family>"
   ```
   It resolves the name to its Nerd Font variant when installed (`Fira Code` -> `FiraCode Nerd Font`), because nvim, tide, eza and the SketchyBar icons need the Nerd Font glyphs. It then rewrites:
   - `home/.config/ghostty/config` `font-family`, and reloads Ghostty (SIGUSR2)
   - `home/.config/wezterm/wezterm.lua` `local FONT` (WezTerm reloads itself)
   - `home/.config/sketchybar/sketchybarrc` `icon.font` / `label.font` families, keeping style and size, and reloads SketchyBar
3. If the script stops with `ERROR: font ... is not installed`, do not edit the configs by hand. Add the matching `pkgs.nerd-fonts.<name>` package to `home.packages` in `~/.dotfiles/home.nix` (look the attribute up with `nix search nixpkgs nerd-fonts`), tell the user to run `~/.dotfiles/rebuild.sh` (it needs sudo), and retry afterwards.
4. Keep the machine reproducible: if the chosen font is not declared in `home.nix` or as a Homebrew cask in `configuration.nix`, point that out and offer to declare it (the `# the font everything renders in` line in `home.nix`).
5. Report the resolved family and the `--current` output. Remind the user that already-open nvim/fish sessions pick up the font immediately because they draw in the terminal; nothing else needs restarting.

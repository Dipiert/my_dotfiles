#!/usr/bin/env bash
# Symlink the dotfiles in this repo into place. Existing files are backed up
# with a .bak.<timestamp> suffix before being replaced. Safe to re-run.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$REPO/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "ok       $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="$dest.bak.$(date +%s)"
    mv "$dest" "$backup"
    echo "backup   $dest -> $backup"
  fi
  ln -s "$src" "$dest"
  echo "linked   $dest -> $src"
}

link hypr/bindings.lua                    "$HOME/.config/hypr/bindings.lua"
link hypr/autostart.lua                   "$HOME/.config/hypr/autostart.lua"
link hyprspan/hyprspan-rebuild            "$HOME/.local/bin/hyprspan-rebuild"
link hyprspan/local-xwayland-order.patch  "$HOME/.local/lib/hyprspan/local-xwayland-order.patch"

echo
echo "Done. On a fresh machine, build the plugin next: hyprspan-rebuild"
echo "then restart Hyprland (omarchy restart hyprland) to load it."

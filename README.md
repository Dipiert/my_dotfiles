# my_dotfiles

Personal dotfiles, including a Citrix multi-monitor fullscreen setup for
[Omarchy](https://omarchy.org) / Hyprland.

## Citrix on Hyprland

Hyprland does not implement `_NET_WM_FULLSCREEN_MONITORS`, so X11
remote-desktop clients (Citrix Workspace / Wfica) cannot span fullscreen
across several monitors on their own. This repo carries the pieces that fix
that:

| Repo file | Installed to | Purpose |
|---|---|---|
| `hypr/autostart.lua` | `~/.config/hypr/autostart.lua` | Loads the [hyprspan](https://github.com/gondhijagapathi/hyprspan) plugin at startup |
| `hypr/bindings.lua` | `~/.config/hypr/bindings.lua` | Passes Super+Left/Right through to Citrix so Windows Snap works; normal focus behavior elsewhere |
| `hyprspan/hyprspan-rebuild` | `~/.local/bin/hyprspan-rebuild` | Rebuilds the plugin against the running Hyprland version |
| `hyprspan/local-xwayland-order.patch` | `~/.local/lib/hyprspan/local-xwayland-order.patch` | Local patch: orders XWayland monitors by physical position so Citrix sees the real left-to-right layout |

The compiled `hyprspan.so` is **not** stored here — it is built per Hyprland
version by `hyprspan-rebuild`, which clones upstream, applies the local patch,
and installs a versioned `.so` under `~/.local/lib/hyprspan/`.

## Install

```sh
git clone git@github.com:Dipiert/my_dotfiles.git
cd my_dotfiles
./install.sh        # symlinks files into place, backs up anything it replaces
hyprspan-rebuild    # build the plugin (needs Hyprland running + build deps)
omarchy restart hyprland
```

## After a Hyprland upgrade

hyprspan hooks Hyprland internals, so it must be recompiled after every
Hyprland upgrade:

```sh
hyprspan-rebuild
omarchy restart hyprland
```

The script pins the last 0.56.x-compatible upstream commit for Hyprland 0.56
and uses `origin/main` for newer versions. If the local patch stops applying,
update `hyprspan/local-xwayland-order.patch` in this repo.

## Shell dotfiles

`.alias`, `.env`, `.functions`, `.inputrc` are legacy shell files, kept for
reference; source them from your shell rc if you want them.

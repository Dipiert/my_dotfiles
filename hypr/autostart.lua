-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- hyprspan: let X11 remote-desktop clients (Citrix) span fullscreen across
-- several monitors via _NET_WM_FULLSCREEN_MONITORS, which Hyprland does not
-- implement itself. Rebuild after Hyprland upgrades with: hyprspan-rebuild
o.exec_on_start("hyprctl plugin load '" .. (os.getenv("HOME") or "") .. "/.local/lib/hyprspan/hyprspan.so'")

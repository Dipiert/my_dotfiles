-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Pass Super + arrow keys through to Citrix (Wfica) so Windows Snap can use
-- them. Elsewhere, keep Omarchy's default window-focus behavior.
local function focus_or_pass_to_citrix(direction)
  return function()
    local window = hl.get_active_window()
    if window and ((window.class or ""):lower() == "wfica") then
      return { ok = false }
    end

    hl.dispatch(hl.dsp.focus({ direction = direction }))
  end
end

o.rebind("SUPER + LEFT", "Focus on left window (pass to Citrix)", focus_or_pass_to_citrix("l"), { auto_consuming = true })
o.rebind("SUPER + RIGHT", "Focus on right window (pass to Citrix)", focus_or_pass_to_citrix("r"), { auto_consuming = true })

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

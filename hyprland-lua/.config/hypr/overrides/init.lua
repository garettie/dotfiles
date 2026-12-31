-- My settings on top of CachyOS's stock Hyprland config (cachyos-hypr-noctalia).
-- Written for Hyprland 0.57 and Noctalia v5.
--
-- Install:
--   cd ~/dotfiles && stow hyprland-lua
--   echo 'require("overrides")' >> ~/.config/hypr/hyprland.lua
-- Check:  Hyprland --verify-config
-- Undo:   delete that require line from hyprland.lua

require("overrides.keybinds")
require("overrides.monitor")
require("overrides.variables")
require("overrides.decorations")
require("overrides.animations")
require("overrides.windowrules")

-- Charm (CharmTone) - made by charm-theme. The gradient on the focused window.
-- Corner radius comes from Dux (dms/layout.lua), so this file is the same in both modes.
local focused = { colors = { "rgb(6b50ff)", "rgb(ff60ff)", "rgb(ff7f90)" }, angle = 45 }
local idle = "rgb(3a3943)"

hl.config({
    general = { col = { active_border = focused, inactive_border = idle } },
    group = {
        col = { border_active = focused, border_inactive = idle, border_locked_active = "rgb(e8fe96)", border_locked_inactive = idle },
        groupbar = {
            text_color = "rgb(fffaf1)",
            col = { active = "rgb(6b50ff)", inactive = "rgb(3a3943)", locked_active = "rgb(9c35e1)", locked_inactive = "rgb(3a3943)" },
        },
    },
    misc = { background_color = "rgb(201f26)" }, -- shown for a moment before the wallpaper loads
})

local mauve = "rgb(cba6f7)"
local green = "rgb(a6e3a1)"

hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 10,
        border_size = 2,
        col = {
            active_border   = { colors = { mauve, green }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },
})

-- Use the normal cursor theme from ~/.config/uwsm/env (XCURSOR_THEME). With Hyprland's own cursor format on,
-- it picks the only theme installed in that format, Bibata-Modern-Ice, when the chosen one isn't available in it.
hl.config({ cursor = { enable_hyprcursor = false } })

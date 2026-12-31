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

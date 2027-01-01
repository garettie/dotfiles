-- Only the rules CachyOS doesn't already cover

local floating = {
    { class = "^(CachyOSHello|zenity)$" },
    { class = "^(polkit-gnome-authentication-agent-1|hyprpolkitagent|org.kde.polkit-kde-authentication-agent-1|qt-sudo)$" },
    { class = "^(xdg-desktop-portal-kde|xdg-desktop-portal-hyprland)$" },
    { title = "^(Save File|Steam - Self Updater|Steam Settings)$" },
}
for _, match in ipairs(floating) do hl.window_rule({ match = match, float = true }) end

hl.window_rule({ match = { class = "^(steam)$" },   workspace = "2 silent" })
-- Big Picture switches to workspace 2 instead of opening there unseen, so it shows when streaming to the TV
hl.window_rule({ match = { class = "^(steam)$", title = "^(Steam Big Picture Mode)$" }, workspace = "2", fullscreen = true })
hl.window_rule({ match = { class = "^(discord)$" }, workspace = "3 silent" })

local media = { float = true, size = { 960, 540 }, move = { "monitor_w*0.25", "monitor_h*0.25" } }
for _, match in ipairs({
    { title = "^([Pp]icture[- ]in[- ][Pp]icture)$" },
    { class = "^(imv|mpv|io\\.github\\.celluloid_player\\.Celluloid|danmufloat|termfloat|nemo|ncmpcpp)$" },
}) do
    hl.window_rule({ match = match, float = media.float, size = media.size, move = media.move })
end
hl.window_rule({ match = { class = "^(danmufloat)$" }, pin = true })
hl.window_rule({ match = { class = "^(danmufloat|termfloat)$" }, rounding = 5 })

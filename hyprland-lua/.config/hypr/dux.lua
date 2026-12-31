-- Smooth login: no Hyprland logo, and no fade on the wallpaper that ~/.local/bin/dux-start
-- shows until Dux Shell has loaded.
hl.config({ misc = { disable_hyprland_logo = true, disable_splash_rendering = true, background_color = "rgb(141218)" } })
hl.layer_rule({ match = { namespace = "^(wallpaper)$" }, no_anim = true })

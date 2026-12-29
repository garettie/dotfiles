-- Crush (Charmtone Pantera), from github.com/charmbracelet/crush
--
-- To make another theme: copy this file, change the colours, and set THEME in
-- wezterm.lua to the new file's name. It needs to return the same two tables.

local c = {
  pepper = '#201F26', bbq = '#2D2C36', char = '#3A3943', iron = '#4D4C57', squid = '#858392',
  smoke = '#BFBCC8', sash = '#ECEBF0', salt = '#F7F6FB', butter = '#FFFAF1',
  charple = '#6B50FF', hazy = '#8B75FF', guppy = '#7272FF', dolly = '#FF60FF', blush = '#FF84FF',
  coral = '#FF577D', tuna = '#FF6DAA', guac = '#12C78F', julep = '#00FFB2',
  mustard = '#F5EF34', zest = '#E8FE96', malibu = '#00A4FF', sardine = '#4FBEFE',
}

return {
  -- Used by wezterm.lua for tab titles, the status bar and menus
  ui = {
    background = c.pepper,
    surface = c.bbq,
    text = c.sash,
    muted = c.squid,
    accent = c.dolly, -- active tab
    key = c.hazy, -- shortcut hints
    danger = c.coral, -- admin tabs
    alert = c.julep, -- a Claude is finished or needs you
  },

  -- Passed straight to WezTerm (config.colors)
  colors = {
    foreground = c.sash,
    background = c.pepper,
    cursor_bg = c.dolly,
    cursor_fg = c.pepper,
    cursor_border = c.dolly,
    selection_bg = c.charple,
    selection_fg = c.butter,
    split = c.charple, -- the line between panes
    scrollbar_thumb = c.iron,
    ansi = { c.bbq, c.coral, c.guac, c.mustard, c.charple, c.dolly, c.malibu, c.smoke },
    brights = { c.squid, c.tuna, c.julep, c.zest, c.guppy, c.blush, c.sardine, c.salt },
    copy_mode_active_highlight_bg = { Color = c.dolly },
    copy_mode_active_highlight_fg = { Color = c.pepper },
    copy_mode_inactive_highlight_bg = { Color = c.char },
    copy_mode_inactive_highlight_fg = { Color = c.sash },
    quick_select_label_bg = { Color = c.dolly },
    quick_select_label_fg = { Color = c.pepper },
    quick_select_match_bg = { Color = c.char },
    quick_select_match_fg = { Color = c.sash },
    tab_bar = {
      background = c.pepper,
      active_tab = { bg_color = c.pepper, fg_color = c.dolly, intensity = 'Bold' },
      inactive_tab = { bg_color = c.pepper, fg_color = c.squid },
      inactive_tab_hover = { bg_color = c.bbq, fg_color = c.sash },
      new_tab = { bg_color = c.pepper, fg_color = c.squid },
      new_tab_hover = { bg_color = c.bbq, fg_color = c.sash },
    },
  },
}

-- WezTerm config. Saves are picked up live, no restart needed.
-- Lost? Press Ctrl+Shift+? for a menu of everything (press an item's letter to run it).

local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

---------------------------------------------------------------------------
-- The bits you're most likely to change
---------------------------------------------------------------------------
local THEME = "crush" -- a file in the themes folder
local DEFAULT_FONT = "Iosevka Nerd Font" -- used until you pick one from the menu
local FONT_SIZE = 12
local FONT_WEIGHT = "Medium" -- 'Regular' is thinner, 'DemiBold' heavier
local OPACITY = 1.0 -- 1.0 = solid
local PADDING = 14

-- Fonts offered by "Change font" in the menu. Add any installed font by name.
local FONTS = {
	"Iosevka Nerd Font",
	"Iosevka Nerd Font Mono",
	"CommitMono Nerd Font",
	"CartographCF Nerd Font",
	"Cascadia Code",
	"Cascadia Mono",
	"Consolas",
}

---------------------------------------------------------------------------
-- Theme: the colours live in themes/<THEME>.lua
---------------------------------------------------------------------------
local theme = require("themes." .. THEME)
local ui = theme.ui

config.colors = theme.colors
config.command_palette_bg_color = ui.surface
config.command_palette_fg_color = ui.text

---------------------------------------------------------------------------
-- Font: whatever you last picked from the menu, stored in font.txt
---------------------------------------------------------------------------
local font_file = wezterm.home_dir .. "/.config/wezterm/font.txt"

local function saved_font()
	local f = io.open(font_file, "r")
	if not f then
		return nil
	end
	local name = (f:read("*l") or ""):match("^%s*(.-)%s*$")
	f:close()
	return name ~= "" and name or nil
end

local font = saved_font() or DEFAULT_FONT
config.font = wezterm.font_with_fallback({
	{ family = font, weight = FONT_WEIGHT },
	{ family = "Iosevka Nerd Font", weight = FONT_WEIGHT },
	"Symbols Nerd Font Mono",
})
-- ClearType-style smoothing. WezTerm's default leaves some strokes sharp and others grey.
config.freetype_load_target = "Light"
config.freetype_render_target = "HorizontalLcd"
config.font_size = FONT_SIZE

---------------------------------------------------------------------------
-- Window: no title bar, GlazeWM does the rest
---------------------------------------------------------------------------
config.window_decorations = "RESIZE" -- borderless, but still tileable by GlazeWM
config.window_background_opacity = OPACITY
config.window_padding = { left = PADDING, right = PADDING, top = PADDING, bottom = PADDING }
config.adjust_window_size_when_changing_font_size = false
config.inactive_pane_hsb = { saturation = 0.8, brightness = 0.6 } -- dims panes you're not in
config.max_fps = 144
config.audible_bell = "Disabled"
config.scrollback_lines = 20000
config.check_for_updates = false
-- Closing the whole window (GlazeWM's Alt+Shift+Q) asks, except that update_close_prompt
-- below turns this off while the window has just one split in one tab
config.window_close_confirmation = "AlwaysPrompt"
config.skip_close_confirmation_for_processes_named = {}
config.status_update_interval = 250 -- how often (ms) that is checked

-- Flat, tmux-style bar at the bottom (Zebar has the top)
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false
config.tab_max_width = 32

-- Claude Code starts its title with ◐/◑ while it works and ✳ once it has finished or is
-- waiting on you. When a split goes from one to the other, its tab gets a ● until you
-- go to that split.
local function claude_state(title)
	if title:find("^✳") then
		return "idle"
	end
	for _, glyph in ipairs({ "◐", "◓", "◑", "◒" }) do
		if title:sub(1, #glyph) == glyph then
			return "working"
		end
	end
	return ""
end

local function claudes_ready(tab)
	local ready = 0
	for _, p in ipairs(tab.panes) do
		local key = "claude_" .. p.pane_id
		local state = claude_state(p.title)
		if state ~= "idle" then
			wezterm.GLOBAL[key] = state
		elseif wezterm.GLOBAL[key] == "working" then
			wezterm.GLOBAL[key] = "ready"
		end
		if wezterm.GLOBAL[key] == "ready" then
			if tab.is_active and p.is_active and wezterm.GLOBAL.focused_window == tab.window_id then
				wezterm.GLOBAL[key] = "" -- you're looking at it
			else
				ready = ready + 1
			end
		end
	end
	return ready
end

local function note_focus(window)
	if window:is_focused() then
		wezterm.GLOBAL.focused_window = window:window_id()
	elseif wezterm.GLOBAL.focused_window == window:window_id() then
		wezterm.GLOBAL.focused_window = -1
	end
end
-- Claude calls every tab "Claude Code" until it has a topic, so put the project folder first:
-- "✳ my-project", then "✳ my-project: the topic"
local function claude_title(pane)
	local glyph, topic = pane.title:match("^(%S+)%s+(.*)$")
	local cwd = pane.current_working_dir
	local folder = cwd and cwd.file_path:gsub("/+$", ""):match("([^/]+)$")
	if not (glyph and folder) then
		return pane.title
	end
	return glyph .. " " .. folder .. (topic ~= "Claude Code" and ": " .. topic or "")
end

wezterm.on("format-tab-title", function(tab, _, _, _, hover, max_width)
	local title = tab.active_pane.title
	if tab.tab_title ~= "" then
		title = tab.tab_title
	elseif claude_state(title) ~= "" then
		title = claude_title(tab.active_pane)
	end
	local admin = title:find("^Administrator") ~= nil or title:find("^Admin") ~= nil
	title = title:gsub("^Administrator:%s*", "Admin: "):gsub("%.exe$", "")
	if tab.active_pane.is_zoomed then
		title = "[zoomed] " .. title
	end
	local ready = claudes_ready(tab)
	local mark = ready == 0 and "" or (ready == 1 and "● " or ready .. "● ")
	local room = max_width - 1 - wezterm.column_width(mark)
	local text = wezterm.truncate_right(string.format(" %d  %s", tab.tab_index + 1, title), room) .. " "
	local fg = tab.is_active and ui.accent or (hover and ui.text or ui.muted)
	if admin then
		fg = ui.danger
	end -- admin tabs are always red
	return {
		{ Background = { Color = ui.background } },
		{ Foreground = { Color = fg } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = text },
		{ Foreground = { Color = ui.alert or ui.accent } },
		{ Text = mark },
	}
end)

local function update_close_prompt(window)
	local splits = 0
	for _, tab in ipairs(window:mux_window():tabs()) do
		splits = splits + #tab:panes()
	end
	local wanted = splits <= 1 and "NeverPrompt" or nil
	local overrides = window:get_config_overrides() or {}
	if overrides.window_close_confirmation ~= wanted then
		overrides.window_close_confirmation = wanted
		window:set_config_overrides(overrides)
	end
end

-- The hint dims while the window isn't focused. That change is also what makes WezTerm
-- redraw the tabs when you come back, which clears the ●.
local function draw_status(window)
	note_focus(window)
	update_close_prompt(window)
	window:set_right_status(wezterm.format({
		{ Foreground = { Color = window:is_focused() and ui.key or ui.muted } },
		{ Text = "ctrl+shift+?" },
		{ Foreground = { Color = ui.muted } },
		{ Text = " menu  " },
	}))
end
wezterm.on("update-status", draw_status)
wezterm.on("window-focus-changed", draw_status)

---------------------------------------------------------------------------
-- Shells: Arch by default, PowerShell on request
---------------------------------------------------------------------------
local ARCH = "WSL:archlinux"
local POWERSHELL = { "powershell.exe", "-NoLogo" }

config.wsl_domains = { { name = ARCH, distribution = "archlinux", default_cwd = "~" } }
config.default_domain = ARCH
config.default_prog = POWERSHELL -- only used for Windows (non-WSL) tabs and splits

local arch_tab = act.SpawnCommandInNewTab({ domain = { DomainName = ARCH } })
local powershell_tab =
	act.SpawnCommandInNewTab({ domain = { DomainName = "local" }, args = POWERSHELL, cwd = wezterm.home_dir })

-- Windows won't put an admin shell inside a normal window. With gsudo installed it
-- opens as a tab here; without it, as a separate admin WezTerm window.
local GSUDO = "C:\\Program Files\\gsudo\\Current\\gsudo.exe"
local admin_powershell = wezterm.action_callback(function(window, pane)
	if #wezterm.glob(GSUDO) > 0 then
		local tab = window:mux_window():spawn_tab({
			domain = { DomainName = "local" },
			args = { GSUDO, "powershell.exe", "-NoLogo" },
			cwd = wezterm.home_dir,
		})
		tab:set_title("Admin: PowerShell")
		return
	end
	wezterm.background_child_process({
		"powershell.exe",
		"-NoProfile",
		"-WindowStyle",
		"Hidden",
		"-Command",
		string.format(
			"Start-Process -Verb RunAs -FilePath '%s\\wezterm-gui.exe' -ArgumentList 'start --always-new-process --domain local -- powershell.exe -NoLogo'",
			wezterm.executable_dir
		),
	})
end)

---------------------------------------------------------------------------
-- Splits
---------------------------------------------------------------------------
local split_right = act.SplitHorizontal({ domain = "CurrentPaneDomain" })
local split_down = act.SplitVertical({ domain = "CurrentPaneDomain" })

-- Splits whichever way has more room, like a tiling window manager
local split_auto = wezterm.action_callback(function(window, pane)
	local d = pane:get_dimensions()
	window:perform_action(d.pixel_width >= d.pixel_height and split_right or split_down, pane)
end)

-- Turns two side-by-side splits into stacked ones, or back. WezTerm has no action for this,
-- so its command line tool moves the second split; whatever runs in it keeps running.
local flip_splits = wezterm.action_callback(function(window, pane)
	local tab = window:active_tab()
	tab:set_zoomed(false)
	local panes = tab:panes_with_info()
	if #panes ~= 2 then
		window:toast_notification("WezTerm", "Flip only works with exactly two splits", nil, 4000)
		return
	end
	local first, second = panes[1], panes[2]
	local side_by_side = first.top == second.top
	if first.left > second.left or first.top > second.top then
		first, second = second, first
	end
	local ok, _, err = wezterm.run_child_process({
		wezterm.executable_dir .. "\\wezterm.exe",
		"cli",
		"split-pane",
		"--pane-id",
		tostring(first.pane:pane_id()),
		side_by_side and "--bottom" or "--right",
		"--move-pane-id",
		tostring(second.pane:pane_id()),
	})
	if not ok then
		window:toast_notification("WezTerm", "Could not flip the splits: " .. err, nil, 4000)
	end
	pane:activate()
end)

-- With two splits this swaps them straight away; with more, press the letter of the one to swap with
local swap_splits = wezterm.action_callback(function(window, pane)
	if #window:active_tab():panes() == 2 then
		window:perform_action(act.RotatePanes("Clockwise"), pane)
		pane:activate()
	else
		window:perform_action(act.PaneSelect({ mode = "SwapWithActive" }), pane)
	end
end)

local split_to_tab = wezterm.action_callback(function(window, pane)
	if #window:active_tab():panes() > 1 then
		pane:move_to_new_tab()
		pane:activate()
	end
end)

---------------------------------------------------------------------------
-- Menus
---------------------------------------------------------------------------
local pick_font = wezterm.action_callback(function(window, pane)
	local choices = {}
	for _, name in ipairs(FONTS) do
		table.insert(choices, { id = name, label = name .. (name == font and "  (current)" or "") })
	end
	window:perform_action(
		act.InputSelector({
			title = "Change font",
			choices = choices,
			action = wezterm.action_callback(function(win, _, id)
				if not id then
					return
				end
				local f, err = io.open(font_file, "w")
				if not f then
					win:toast_notification("WezTerm", "Could not save font: " .. tostring(err), nil, 4000)
					return
				end
				f:write(id .. "\n")
				f:close()
				wezterm.reload_configuration()
			end),
		}),
		pane
	)
end)

-- Closing one split never asks. Closing a tab only asks if it has several splits.
-- (It asks with a list because WezTerm's own prompt draws blank when opened from the menu.)
local close_pane = act.CloseCurrentPane({ confirm = false })
local close_tab = wezterm.action_callback(function(window, pane)
	local close = act.CloseCurrentTab({ confirm = false })
	local splits = #window:active_tab():panes()
	if splits == 1 then
		window:perform_action(close, pane)
		return
	end
	window:perform_action(
		act.InputSelector({
			title = "Close tab?",
			choices = {
				{ id = "no", label = "No, keep this tab" },
				{ id = "yes", label = string.format("Yes, close all %d splits", splits) },
			},
			action = wezterm.action_callback(function(win, p, id)
				if id == "yes" then
					win:perform_action(close, p)
				end
			end),
		}),
		pane
	)
end)

local menu_items = {
	{ "Split automatically", "ctrl+shift+enter", split_auto },
	{ "Split to the right", "ctrl+shift+\\", split_right },
	{ "Split downwards", "ctrl+shift+-", split_down },
	{ "Zoom this pane (again to undo)", "ctrl+shift+z", act.TogglePaneZoomState },
	{ "Close this pane", "ctrl+shift+w", close_pane },
	{ "Close this tab", "ctrl+shift+q", close_tab },
	{ "Move between panes", "ctrl+shift+h/j/k/l or arrows", act.ActivatePaneDirection("Next") },
	{ "Resize pane", "ctrl+shift+alt+h/j/k/l or arrows", act.Nop },
	{ "Flip two splits: side by side or stacked", "ctrl+shift+o", flip_splits },
	{ "Swap this split with another", "ctrl+shift+m", swap_splits },
	{ "Move this split to its own tab", "ctrl+shift+b", split_to_tab },
	{ "New Arch tab", "ctrl+shift+t", arch_tab },
	{ "PowerShell tab", "ctrl+shift+s", powershell_tab },
	{ "PowerShell as admin", "ctrl+shift+a", admin_powershell },
	{ "Next tab", "ctrl+tab", act.ActivateTabRelative(1) },
	{ "Search the scrollback", "ctrl+shift+f", act.Search({ CaseInSensitiveString = "" }) },
	{ "Grab a path, URL or hash with the keyboard", "ctrl+shift+space", act.QuickSelect },
	{ "Select text with vim keys", "ctrl+shift+x", act.ActivateCopyMode },
	{ "Change font", "", pick_font },
	{ "All commands", "ctrl+shift+p", act.ActivateCommandPalette },
}

local menu = wezterm.action_callback(function(window, pane)
	local choices = {}
	for i, item in ipairs(menu_items) do
		table.insert(choices, {
			id = tostring(i),
			label = wezterm.format({
				{ Foreground = { Color = ui.text } },
				{ Text = wezterm.pad_right(item[1], 46) },
				{ Foreground = { Color = ui.key } },
				{ Text = item[2] },
			}),
		})
	end
	window:perform_action(
		act.InputSelector({
			title = "Menu",
			choices = choices,
			action = wezterm.action_callback(function(win, p, id)
				if id then
					win:perform_action(menu_items[tonumber(id)][3], p)
				end
			end),
		}),
		pane
	)
end)

---------------------------------------------------------------------------
-- Keys: everything is Ctrl+Shift, so nothing clashes with GlazeWM's Alt keys
---------------------------------------------------------------------------
config.keys = {
	{ key = "?", mods = "CTRL|SHIFT", action = menu },
	{ key = "/", mods = "CTRL|SHIFT", action = menu },

	{ key = "Enter", mods = "CTRL|SHIFT", action = split_auto },
	{ key = "|", mods = "CTRL|SHIFT", action = split_right },
	{ key = "\\", mods = "CTRL|SHIFT", action = split_right },
	{ key = "_", mods = "CTRL|SHIFT", action = split_down },
	{ key = "-", mods = "CTRL|SHIFT", action = split_down },
	{ key = "W", mods = "CTRL|SHIFT", action = close_pane },
	{ key = "Q", mods = "CTRL|SHIFT", action = close_tab },
	{ key = "O", mods = "CTRL|SHIFT", action = flip_splits },
	{ key = "M", mods = "CTRL|SHIFT", action = swap_splits },
	{ key = "B", mods = "CTRL|SHIFT", action = split_to_tab },

	{ key = "T", mods = "CTRL|SHIFT", action = arch_tab },
	{ key = "S", mods = "CTRL|SHIFT", action = powershell_tab },
	{ key = "A", mods = "CTRL|SHIFT", action = admin_powershell },

	-- Same as your Windows Terminal: Ctrl+C copies if text is selected, Ctrl+V pastes
	{
		key = "c",
		mods = "CTRL",
		action = wezterm.action_callback(function(window, pane)
			if window:get_selection_text_for_pane(pane) ~= "" then
				window:perform_action(act.Multiple({ act.CopyTo("Clipboard"), act.ClearSelection }), pane)
			else
				window:perform_action(act.SendKey({ key = "c", mods = "CTRL" }), pane)
			end
		end),
	},
	{ key = "v", mods = "CTRL", action = act.PasteFrom("Clipboard") },

	-- Alt+Enter belongs to GlazeWM (opens a new terminal)
	{ key = "Enter", mods = "ALT", action = act.DisableDefaultAssignment },
}

-- GlazeWM moves between windows with Alt+HJKL; this is the same thing between panes.
-- (Arrow keys already do this in WezTerm by default.)
for key, dir in pairs({ H = "Left", J = "Down", K = "Up", L = "Right" }) do
	table.insert(config.keys, { key = key, mods = "CTRL|SHIFT", action = act.ActivatePaneDirection(dir) })
	table.insert(config.keys, { key = key, mods = "CTRL|SHIFT|ALT", action = act.AdjustPaneSize({ dir, 3 }) })
end

config.mouse_bindings = {
	-- Right-click: copy if text is selected, otherwise paste
	{
		event = { Down = { streak = 1, button = "Right" } },
		mods = "NONE",
		action = wezterm.action_callback(function(window, pane)
			if window:get_selection_text_for_pane(pane) ~= "" then
				window:perform_action(act.Multiple({ act.CopyTo("Clipboard"), act.ClearSelection }), pane)
			else
				window:perform_action(act.PasteFrom("Clipboard"), pane)
			end
		end),
	},
}

-- Ctrl+click opens links, also in programs that handle the mouse themselves (Claude Code).
-- The press is swallowed so the program doesn't see half a click.
for _, reporting in ipairs({ true, false }) do
	table.insert(config.mouse_bindings, {
		event = { Down = { streak = 1, button = "Left" } },
		mods = "CTRL",
		mouse_reporting = reporting,
		action = act.Nop,
	})
	table.insert(config.mouse_bindings, {
		event = { Up = { streak = 1, button = "Left" } },
		mods = "CTRL",
		mouse_reporting = reporting,
		action = act.OpenLinkAtMouseCursor,
	})
end

return config

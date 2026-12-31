local defaults = require("overrides.defaults")
local mod, uwsm = defaults.mod, defaults.uwsm

local function run(cmd) return hl.dsp.exec_cmd(cmd) end
local function noctalia(cmd) return run("noctalia msg " .. cmd) end

-- Launch the first app, or the second if the first isn't installed.
local function app(names)
    return run(("if command -v %s >/dev/null; then %s%s; else %s%s; fi"):format(names[1], uwsm, names[1], uwsm, names[2]))
end

-- Drop every CachyOS bind so no key does two things.
hl.unbind("all")

hl.bind(mod .. " + Return", run(uwsm .. defaults.terminal))
hl.bind(mod .. " + Q",      hl.dsp.window.close())
hl.bind(mod .. " + E",      app(defaults.file_manager))
hl.bind(mod .. " + B",      app(defaults.browser))

hl.bind(mod .. " + F",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mod .. " + T",         hl.dsp.layout("togglesplit"))

-- Noctalia
hl.bind(mod .. " + Space",    noctalia("panel-toggle launcher"))
hl.bind(mod .. " + comma",    noctalia("panel-toggle control-center"))
hl.bind(mod .. " + slash",    noctalia("settings-toggle"))
hl.bind(mod .. " + CTRL + L", noctalia("session lock"))
hl.bind(mod .. " + M",        noctalia("panel-toggle session"))
hl.bind(mod .. " + V",        noctalia("panel-toggle clipboard"))
hl.bind(mod .. " + W",        noctalia("window-switcher"))

-- Volume and media
hl.bind(mod .. " + Insert",         noctalia("volume-up"))
hl.bind(mod .. " + Delete",         noctalia("volume-down"))
hl.bind(mod .. " + SHIFT + Delete", noctalia("volume-mute"))
hl.bind(mod .. " + SHIFT + comma",  noctalia("media previous"))
hl.bind(mod .. " + SHIFT + period", noctalia("media next"))
hl.bind(mod .. " + period",         noctalia("media toggle"))

-- Dedicated media keys, same as CachyOS
hl.bind("XF86AudioRaiseVolume",  noctalia("volume-up"),       { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  noctalia("volume-down"),     { locked = true, repeating = true })
hl.bind("XF86AudioMute",         noctalia("volume-mute"),     { locked = true })
hl.bind("XF86AudioMicMute",      noctalia("mic-mute"),        { locked = true })
hl.bind("XF86AudioPlay",         noctalia("media toggle"),    { locked = true })
hl.bind("XF86AudioPause",        noctalia("media toggle"),    { locked = true })
hl.bind("XF86AudioNext",         noctalia("media next"),      { locked = true })
hl.bind("XF86AudioPrev",         noctalia("media previous"),  { locked = true })
hl.bind("XF86MonBrightnessUp",   noctalia("brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", noctalia("brightness-down"), { locked = true, repeating = true })

-- Screenshots: saved to ~/Pictures/Screenshots and copied
local save = [[d=~/Pictures/Screenshots; mkdir -p "$d"; grim %s - | tee "$d/screenshot-$(date +%%Y%%m%%d-%%H%%M%%S).png" | wl-copy --type image/png]]
hl.bind("Print",         run(save:format("")))
hl.bind("SHIFT + Print", run([[g=$(slurp) || exit 0; ]] .. save:format([[-g "$g"]])))

-- Focus and move windows with hjkl
for key, dir in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
    hl.bind(mod .. " + " .. key,         hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
end

-- Workspaces 1-10 (0 is 10)
for i = 1, 10 do
    hl.bind(mod .. " + " .. i % 10,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i % 10, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Drag to move or resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

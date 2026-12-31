-- Apps used by keybinds.lua. The fallback is CachyOS's default, used if mine isn't installed.
-- TERMINAL, FILE_MANAGER and BROWSER come from CachyOS's config/variables.lua.

return {
    mod          = "SUPER",
    uwsm         = "uwsm app -- ", -- make this "" if you log in without UWSM
    terminal     = TERMINAL,
    file_manager = { "nautilus", FILE_MANAGER },
    browser      = { "zen-browser", BROWSER },
}

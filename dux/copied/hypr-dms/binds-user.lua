-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("Print")
hl.bind("Print", hl.dsp.exec_cmd("dms screenshot"), { description = "Screenshot: Region" })
hl.unbind("SHIFT + Print")
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("dms screenshot full"), { description = "Screenshot: Full Screen" })

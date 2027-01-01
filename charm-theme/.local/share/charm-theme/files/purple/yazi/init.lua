-- made by charm-theme: the folder path at the top in the theme's gradient, like the tab name in rmpc
local STOPS = { "#6b50ff", "#ff60ff", "#ff7f90" }
local function channel(hex, i) return tonumber(hex:sub(i * 2, i * 2 + 1), 16) end
local function fade(t)
	local i = t < 0.5 and 1 or 2
	local a, b, part = STOPS[i], STOPS[i + 1], t * 2 - (i - 1)
	local c = {}
	for n = 1, 3 do c[n] = math.floor(channel(a, n) * (1 - part) + channel(b, n) * part + 0.5) end
	return string.format("#%02x%02x%02x", c[1], c[2], c[3])
end

local plain = Header.cwd
function Header:cwd()
	local ok, line = pcall(function()
		local max = self._area.w - self._right_width
		if max <= 0 then return "" end
		local text = ui.truncate(ya.readable_path(tostring(self._current.cwd)) .. self:flags(), { max = max, rtl = true })
		local total, spans = utf8.len(text), {}
		for _, code in utf8.codes(text) do
			spans[#spans + 1] = ui.Span(utf8.char(code)):fg(fade(#spans / math.max(total - 1, 1))):bold()
		end
		return ui.Line(spans)
	end)
	return ok and line or plain(self) -- if a yazi update changes something here, fall back to its own path
end

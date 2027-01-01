-- The parts of the Crush theme a colour file can't do. The colours are in themes/crush.lua, which charm-theme writes for each accent.
local api = vim.api
local STEPS = 24 -- NvDashFade0 to NvDashFade23, the same number as DASH in charm-theme's build.py

-- The dashboard picture in the theme's gradient, left to right. NvChad only has one colour for it, so this recolours what it drew.
local function paint()
    local buf, ns = vim.g.nvdash_buf, api.nvim_create_namespace "nvdash"
    if not (buf and api.nvim_buf_is_valid(buf)) or vim.fn.hlexists "NvDashFade0" == 0 then
        return
    end

    local lines, width = {}, 1
    for _, mark in ipairs(api.nvim_buf_get_extmarks(buf, ns, 0, -1, { details = true })) do
        local chunk = mark[4].virt_text and mark[4].virt_text[1]
        if chunk and chunk[2] == "NvDashAscii" then
            table.insert(lines, mark)
            width = math.max(width, api.nvim_strwidth(chunk[1]))
        end
    end

    for _, mark in ipairs(lines) do
        local id, row, details = mark[1], mark[2], mark[4]
        local text, chunks = details.virt_text[1][1], {}
        local col = math.floor((width - api.nvim_strwidth(text)) / 2)
        for _, char in ipairs(vim.fn.split(text, "\\zs")) do
            local step = math.min(math.floor(col / width * STEPS), STEPS - 1)
            table.insert(chunks, { char, "NvDashFade" .. step })
            col = col + api.nvim_strwidth(char)
        end
        api.nvim_buf_set_extmark(buf, ns, row, 0, { id = id, virt_text = chunks, virt_text_win_col = details.virt_text_win_col })
    end
end

local dash = require "nvchad.nvdash"
local open = dash.open
dash.open = function(...)
    open(...)
    paint()
end
paint() -- the first one is drawn before this file loads

-- charm-theme sends this signal after it has rebuilt the colours, so open windows follow the accent.
api.nvim_create_autocmd("Signal", {
    pattern = "SIGUSR1",
    callback = function()
        package.loaded["themes." .. require("nvconfig").base46.theme] = nil
        for name in vim.fs.dir(vim.g.base46_cache) do
            if name ~= "colors" and name ~= "term" then
                dofile(vim.g.base46_cache .. name)
            end
        end
        pcall(function() require("ibl").update() end)
        api.nvim_exec_autocmds("User", { pattern = "NvThemeReload" })
        vim.cmd.redraw { bang = true }
    end,
})

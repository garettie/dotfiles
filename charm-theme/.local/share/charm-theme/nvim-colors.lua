-- Run by charm-theme as "nvim -l": rebuilds the colours NvChad keeps compiled, without starting the editor or its plugins.
local data, config = vim.fn.stdpath "data", vim.fn.stdpath "config"
vim.g.base46_cache = data .. "/base46/"
for _, path in ipairs { data .. "/lazy/ui", data .. "/lazy/base46", config } do
    vim.opt.rtp:prepend(path)
end
require("base46").compile()

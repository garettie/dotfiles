-- Crush (CharmTone) for NvChad - made by charm-theme. Change it in build.py, not here.
local M = { type = "dark" }

M.base_30 = {
    white = "#ecebf0", darker_black = "#19181e", black = "#201f26", black2 = "#2d2c36", one_bg = "#34333d", one_bg2 = "#3a3943", one_bg3 = "#4d4c57",
    grey = "#605f6b", grey_fg = "#858392", grey_fg2 = "#a2a0ad", light_grey = "#bfbcc8", line = "#3a3943", statusline_bg = "#2d2c36", lightbg = "#3a3943",
    red = "#ff577d", baby_pink = "#ff6daa", pink = "#ff60ff", green = "#12c78f", vibrant_green = "#00ffb2", yellow = "#e8fe96", sun = "#f5ef34",
    orange = "#ff985a", teal = "#68ffd6", cyan = "#00a4ff", seablue = "#00a4ff", purple = "#c259ff",
    blue = "#ff84ff", nord_blue = "#ff84ff", dark_purple = "#ff4fbf", folder_bg = "#ff84ff", pmenu_bg = "#a633bf",
}

M.base_16 = {
    base00 = "#201f26", base01 = "#2d2c36", base02 = "#3a3943", base03 = "#4d4c57", base04 = "#bfbcc8", base05 = "#ecebf0", base06 = "#f7f6fb", base07 = "#fffaf1",
    base08 = "#ff577d", base09 = "#ff985a", base0A = "#e8fe96", base0B = "#12c78f", base0C = "#68ffd6", base0D = "#8b75ff", base0E = "#ff84ff", base0F = "#858392",
}

M.polish_hl = {
    defaults = {
        LineNr = { fg = "#605f6b" }, CursorLineNr = { fg = "#ff84ff", bold = true }, WinSeparator = { fg = "#3a3943" }, Folded = { fg = "#a2a0ad" },
        Visual = { bg = "#583966" }, MatchWord = { fg = "#ff4fbf", bg = "#3a3943", bold = true },
        Search = { fg = "#201f26", bg = "#e8fe96" }, IncSearch = { fg = "#201f26", bg = "#ff4fbf" }, CurSearch = { fg = "#201f26", bg = "#ff4fbf" }, Substitute = { fg = "#201f26", bg = "#ff4fbf" },
        PmenuSel = { fg = "#fffaf1", bg = "#a633bf", bold = true }, FloatBorder = { fg = "#a633bf" }, FloatTitle = { fg = "#fffaf1", bg = "#a633bf" },
        Directory = { fg = "#ff84ff" }, Title = { fg = "#ff84ff", bold = true }, Question = { fg = "#ff84ff" }, MoreMsg = { fg = "#ff84ff" }, ModeMsg = { fg = "#ff84ff" },
        WarningMsg = { fg = "#e8fe96" }, Exception = { fg = "#ff84ff" }, DevIconDefault = { fg = "#a2a0ad" },
        LazyH1 = { fg = "#fffaf1", bg = "#a633bf", bold = true }, LazyH2 = { fg = "#ff84ff" }, LazyReasonPlugin = { fg = "#ff79d0" }, LazyNoCond = { fg = "#a2a0ad" },
        NvDashAscii = { fg = "#ff4fbf" }, NvDashButtons = { fg = "#bfbcc8" }, NvDashFooter = { fg = "#858392" },
        NvDashFade0 = { fg = "#6b50ff" },
        NvDashFade1 = { fg = "#7850f9" },
        NvDashFade2 = { fg = "#8550f4" },
        NvDashFade3 = { fg = "#9250ee" },
        NvDashFade4 = { fg = "#9e50e9" },
        NvDashFade5 = { fg = "#ab50e3" },
        NvDashFade6 = { fg = "#b84fde" },
        NvDashFade7 = { fg = "#c54fd8" },
        NvDashFade8 = { fg = "#d24fd2" },
        NvDashFade9 = { fg = "#df4fcd" },
        NvDashFade10 = { fg = "#ec4fc7" },
        NvDashFade11 = { fg = "#f94fc2" },
        NvDashFade12 = { fg = "#ff52bb" },
        NvDashFade13 = { fg = "#ff59b2" },
        NvDashFade14 = { fg = "#ff5fa9" },
        NvDashFade15 = { fg = "#ff65a0" },
        NvDashFade16 = { fg = "#ff6c97" },
        NvDashFade17 = { fg = "#ff728f" },
        NvDashFade18 = { fg = "#ff7886" },
        NvDashFade19 = { fg = "#ff7f7d" },
        NvDashFade20 = { fg = "#ff8574" },
        NvDashFade21 = { fg = "#ff8b6c" },
        NvDashFade22 = { fg = "#ff9263" },
        NvDashFade23 = { fg = "#ff985a" },
    },
    -- mode, folder and position are the three stops of the gradient, left to right
    statusline = {
        St_NormalMode = { fg = "#fffaf1", bg = "#a633bf" }, St_NormalModeSep = { fg = "#a633bf" }, St_InsertMode = { bg = "#ff4fbf" }, St_InsertModeSep = { fg = "#ff4fbf" },
        St_VisualMode = { bg = "#e8fe96" }, St_VisualModeSep = { fg = "#e8fe96" }, St_ReplaceMode = { bg = "#ff577d" }, St_ReplaceModeSep = { fg = "#ff577d" },
        St_cwd_icon = { fg = "#201f26", bg = "#ff4fbf" }, St_cwd_sep = { fg = "#ff4fbf" },
        St_pos_icon = { fg = "#201f26", bg = "#ff985a" }, St_pos_sep = { fg = "#ff985a" }, St_pos_text = { fg = "#ff985a" },
        St_LspHints = { fg = "#68ffd6" }, St_LspInfo = { fg = "#00a4ff" }, St_LspMsg = { fg = "#a2a0ad" },
    },
    tbline = {
        TbBufOn = { fg = "#ff84ff", bold = true }, TbBufOnModified = { fg = "#ff4fbf" }, TbBufOffModified = { fg = "#e8fe96" }, TbBufOnClose = { fg = "#a2a0ad" }, TbBufOffClose = { fg = "#605f6b" },
        TbTabOn = { fg = "#fffaf1", bg = "#a633bf", bold = true }, TbTabOff = { fg = "#bfbcc8" }, TbTabCloseBtn = { fg = "#fffaf1", bg = "#a633bf" }, TBTabTitle = { fg = "#fffaf1", bg = "#a633bf" },
        TbThemeToggleBtn = { fg = "#bfbcc8", bg = "#3a3943" }, TbCloseAllBufsBtn = { fg = "#ff985a", bg = "#3a3943" },
    },
    telescope = {
        TelescopePromptTitle = { fg = "#fffaf1", bg = "#a633bf", bold = true }, TelescopePreviewTitle = { fg = "#201f26", bg = "#ff4fbf", bold = true },
        TelescopePromptPrefix = { fg = "#ff4fbf" }, TelescopeSelection = { bg = "#583966" }, TelescopeMatching = { fg = "#ff4fbf", bg = "none", bold = true },
    },
    nvimtree = {
        NvimTreeRootFolder = { fg = "#ff4fbf" }, NvimTreeCursorLine = { bg = "#583966" }, NvimTreeGitDirty = { fg = "#e8fe96" }, NvimTreeGitNew = { fg = "#12c78f" },
        NvimTreeSpecialFile = { fg = "#ff79d0" }, NvimTreeGitIgnored = { fg = "#605f6b" }, NvimTreeWindowPicker = { fg = "#fffaf1", bg = "#a633bf" },
    },
    whichkey = { WhichKeySeparator = { fg = "#605f6b" }, WhichKeyDesc = { fg = "#ecebf0" }, WhichKeyGroup = { fg = "#ff4fbf" }, WhichKeyValue = { fg = "#858392" } },
    blankline = { IblScope = { fg = "#a633bf" } },
    blink = {
        BlinkCmpMenuBorder = { fg = "#a633bf" }, BlinkCmpDocBorder = { fg = "#4d4c57" }, BlinkCmpSignatureHelpBorder = { fg = "#4d4c57" },
        BlinkCmpLabelMatch = { fg = "#ff4fbf", bold = true }, BlinkCmpSignatureHelpActiveParameter = { fg = "#ff4fbf" },
    },
    lsp = { DiagnosticHint = { fg = "#68ffd6" }, DiagnosticInfo = { fg = "#00a4ff" }, LspSignatureActiveParameter = { fg = "#201f26", bg = "#ff4fbf" }, LspInlayHint = { fg = "#858392" } },
    nvcheatsheet = { NvChAsciiHeader = { fg = "#ff4fbf" } },

    syntax = {
        Identifier = { fg = "#ecebf0" }, Statement = { fg = "#ff84ff" }, Character = { fg = "#12c78f" }, Include = { fg = "#ff84ff" }, Repeat = { fg = "#ff84ff" }, StorageClass = { fg = "#ff84ff" },
        Operator = { fg = "#68ffd6" }, Special = { fg = "#ff60ff" }, SpecialChar = { fg = "#ff60ff" }, Tag = { fg = "#8b75ff" }, Todo = { fg = "#201f26", bg = "#e8fe96" },
    },
    treesitter = {
        ["@variable.builtin"] = { fg = "#ff577d" }, ["@variable.parameter"] = { fg = "#ff6daa" }, ["@variable.member"] = { fg = "#ecebf0" }, ["@variable.member.key"] = { fg = "#8b75ff" },
        ["@property"] = { fg = "#8b75ff" }, ["@module"] = { fg = "#e8fe96" }, ["@constant.macro"] = { fg = "#ff985a" }, ["@string.escape"] = { fg = "#ff60ff" }, ["@string.regex"] = { fg = "#ff60ff" },
        ["@character"] = { fg = "#12c78f" }, ["@attribute"] = { fg = "#ff985a" }, ["@annotation"] = { fg = "#ff985a" }, ["@operator"] = { fg = "#68ffd6" }, ["@constructor"] = { fg = "#e8fe96" },
        ["@keyword.exception"] = { fg = "#ff84ff" }, ["@keyword.repeat"] = { fg = "#ff84ff" }, ["@keyword.storage"] = { fg = "#ff84ff" }, ["@keyword.directive"] = { fg = "#e8fe96" },
        ["@function.macro"] = { fg = "#8b75ff" }, ["@tag"] = { fg = "#8b75ff" }, ["@tag.attribute"] = { fg = "#e8fe96" }, ["@type.builtin"] = { fg = "#ff84ff" },
        ["@markup.heading"] = { fg = "#ff84ff", bold = true }, ["@markup.raw"] = { fg = "#12c78f" }, ["@markup.link"] = { fg = "#8b75ff" }, ["@markup.link.label"] = { fg = "#8b75ff" },
        ["@markup.link.url"] = { fg = "#68ffd6" }, ["@markup.list"] = { fg = "#ff4fbf" }, ["@markup.quote"] = { fg = "#a2a0ad" },
        ["@comment.todo"] = { fg = "#201f26", bg = "#e8fe96" }, ["@comment.note"] = { fg = "#201f26", bg = "#00a4ff" }, ["@comment.warning"] = { fg = "#201f26", bg = "#ff985a" }, ["@comment.danger"] = { fg = "#201f26", bg = "#ff577d" },
        -- markdown headings, also in render-markdown
        ["@markup.heading.1.markdown"] = { fg = "#ff985a", bold = true }, RenderMarkdownH1 = { fg = "#ff985a", bold = true }, RenderMarkdownH1Bg = { bg = "#3f302d" },
        ["@markup.heading.2.markdown"] = { fg = "#ff7b82", bold = true }, RenderMarkdownH2 = { fg = "#ff7b82", bold = true }, RenderMarkdownH2Bg = { bg = "#3f2c33" },
        ["@markup.heading.3.markdown"] = { fg = "#ff5eab", bold = true }, RenderMarkdownH3 = { fg = "#ff5eab", bold = true }, RenderMarkdownH3Bg = { bg = "#3f2839" },
        ["@markup.heading.4.markdown"] = { fg = "#e14fcc", bold = true }, RenderMarkdownH4 = { fg = "#e14fcc", bold = true }, RenderMarkdownH4Bg = { bg = "#3b263d" },
        ["@markup.heading.5.markdown"] = { fg = "#a650e5", bold = true }, RenderMarkdownH5 = { fg = "#a650e5", bold = true }, RenderMarkdownH5Bg = { bg = "#332641" },
        ["@markup.heading.6.markdown"] = { fg = "#6b50ff", bold = true }, RenderMarkdownH6 = { fg = "#6b50ff", bold = true }, RenderMarkdownH6Bg = { bg = "#2a2644" },
        RenderMarkdownCode = { bg = "#19181e" }, RenderMarkdownCodeInline = { fg = "#12c78f", bg = "#2d2c36" }, RenderMarkdownBullet = { fg = "#ff4fbf" }, RenderMarkdownDash = { fg = "#3a3943" },
        RenderMarkdownQuote = { fg = "#a633bf" }, RenderMarkdownTableHead = { fg = "#a633bf" }, RenderMarkdownTableRow = { fg = "#a633bf" }, RenderMarkdownLink = { fg = "#8b75ff" },
    },
}

return M

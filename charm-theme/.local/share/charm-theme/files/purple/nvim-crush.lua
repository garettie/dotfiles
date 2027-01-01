-- Crush (CharmTone) for NvChad - made by charm-theme. Change it in build.py, not here.
local M = { type = "dark" }

M.base_30 = {
    white = "#ecebf0", darker_black = "#19181e", black = "#201f26", black2 = "#2d2c36", one_bg = "#34333d", one_bg2 = "#3a3943", one_bg3 = "#4d4c57",
    grey = "#605f6b", grey_fg = "#858392", grey_fg2 = "#a2a0ad", light_grey = "#bfbcc8", line = "#3a3943", statusline_bg = "#2d2c36", lightbg = "#3a3943",
    red = "#ff577d", baby_pink = "#ff6daa", pink = "#ff60ff", green = "#12c78f", vibrant_green = "#00ffb2", yellow = "#e8fe96", sun = "#f5ef34",
    orange = "#ff985a", teal = "#68ffd6", cyan = "#00a4ff", seablue = "#00a4ff", purple = "#c259ff",
    blue = "#8b75ff", nord_blue = "#8b75ff", dark_purple = "#ff60ff", folder_bg = "#8b75ff", pmenu_bg = "#6b50ff",
}

M.base_16 = {
    base00 = "#201f26", base01 = "#2d2c36", base02 = "#3a3943", base03 = "#4d4c57", base04 = "#bfbcc8", base05 = "#ecebf0", base06 = "#f7f6fb", base07 = "#fffaf1",
    base08 = "#ff577d", base09 = "#ff985a", base0A = "#e8fe96", base0B = "#12c78f", base0C = "#68ffd6", base0D = "#8b75ff", base0E = "#ff84ff", base0F = "#858392",
}

M.polish_hl = {
    defaults = {
        LineNr = { fg = "#605f6b" }, CursorLineNr = { fg = "#8b75ff", bold = true }, WinSeparator = { fg = "#3a3943" }, Folded = { fg = "#a2a0ad" },
        Visual = { bg = "#453e6c" }, MatchWord = { fg = "#ff60ff", bg = "#3a3943", bold = true },
        Search = { fg = "#201f26", bg = "#e8fe96" }, IncSearch = { fg = "#201f26", bg = "#ff60ff" }, CurSearch = { fg = "#201f26", bg = "#ff60ff" }, Substitute = { fg = "#201f26", bg = "#ff60ff" },
        PmenuSel = { fg = "#fffaf1", bg = "#6b50ff", bold = true }, FloatBorder = { fg = "#6b50ff" }, FloatTitle = { fg = "#fffaf1", bg = "#6b50ff" },
        Directory = { fg = "#8b75ff" }, Title = { fg = "#8b75ff", bold = true }, Question = { fg = "#8b75ff" }, MoreMsg = { fg = "#8b75ff" }, ModeMsg = { fg = "#8b75ff" },
        WarningMsg = { fg = "#e8fe96" }, Exception = { fg = "#ff84ff" }, DevIconDefault = { fg = "#a2a0ad" },
        LazyH1 = { fg = "#fffaf1", bg = "#6b50ff", bold = true }, LazyH2 = { fg = "#8b75ff" }, LazyReasonPlugin = { fg = "#ff84ff" }, LazyNoCond = { fg = "#a2a0ad" },
        NvDashAscii = { fg = "#ff60ff" }, NvDashButtons = { fg = "#bfbcc8" }, NvDashFooter = { fg = "#858392" },
        NvDashFade0 = { fg = "#6b50ff" },
        NvDashFade1 = { fg = "#7851ff" },
        NvDashFade2 = { fg = "#8553ff" },
        NvDashFade3 = { fg = "#9254ff" },
        NvDashFade4 = { fg = "#9e56ff" },
        NvDashFade5 = { fg = "#ab57ff" },
        NvDashFade6 = { fg = "#b858ff" },
        NvDashFade7 = { fg = "#c55aff" },
        NvDashFade8 = { fg = "#d25bff" },
        NvDashFade9 = { fg = "#df5dff" },
        NvDashFade10 = { fg = "#ec5eff" },
        NvDashFade11 = { fg = "#f95fff" },
        NvDashFade12 = { fg = "#ff61fa" },
        NvDashFade13 = { fg = "#ff64f1" },
        NvDashFade14 = { fg = "#ff67e7" },
        NvDashFade15 = { fg = "#ff69dd" },
        NvDashFade16 = { fg = "#ff6cd4" },
        NvDashFade17 = { fg = "#ff6fca" },
        NvDashFade18 = { fg = "#ff72c0" },
        NvDashFade19 = { fg = "#ff74b7" },
        NvDashFade20 = { fg = "#ff77ad" },
        NvDashFade21 = { fg = "#ff7aa3" },
        NvDashFade22 = { fg = "#ff7c9a" },
        NvDashFade23 = { fg = "#ff7f90" },
    },
    -- mode, folder and position are the three stops of the gradient, left to right
    statusline = {
        St_NormalMode = { fg = "#fffaf1", bg = "#6b50ff" }, St_NormalModeSep = { fg = "#6b50ff" }, St_InsertMode = { bg = "#ff60ff" }, St_InsertModeSep = { fg = "#ff60ff" },
        St_VisualMode = { bg = "#e8fe96" }, St_VisualModeSep = { fg = "#e8fe96" }, St_ReplaceMode = { bg = "#ff577d" }, St_ReplaceModeSep = { fg = "#ff577d" },
        St_cwd_icon = { fg = "#201f26", bg = "#ff60ff" }, St_cwd_sep = { fg = "#ff60ff" },
        St_pos_icon = { fg = "#201f26", bg = "#ff7f90" }, St_pos_sep = { fg = "#ff7f90" }, St_pos_text = { fg = "#ff7f90" },
        St_LspHints = { fg = "#68ffd6" }, St_LspInfo = { fg = "#00a4ff" }, St_LspMsg = { fg = "#a2a0ad" },
    },
    tbline = {
        TbBufOn = { fg = "#8b75ff", bold = true }, TbBufOnModified = { fg = "#ff60ff" }, TbBufOffModified = { fg = "#e8fe96" }, TbBufOnClose = { fg = "#a2a0ad" }, TbBufOffClose = { fg = "#605f6b" },
        TbTabOn = { fg = "#fffaf1", bg = "#6b50ff", bold = true }, TbTabOff = { fg = "#bfbcc8" }, TbTabCloseBtn = { fg = "#fffaf1", bg = "#6b50ff" }, TBTabTitle = { fg = "#fffaf1", bg = "#6b50ff" },
        TbThemeToggleBtn = { fg = "#bfbcc8", bg = "#3a3943" }, TbCloseAllBufsBtn = { fg = "#ff7f90", bg = "#3a3943" },
    },
    telescope = {
        TelescopePromptTitle = { fg = "#fffaf1", bg = "#6b50ff", bold = true }, TelescopePreviewTitle = { fg = "#201f26", bg = "#ff60ff", bold = true },
        TelescopePromptPrefix = { fg = "#ff60ff" }, TelescopeSelection = { bg = "#453e6c" }, TelescopeMatching = { fg = "#ff60ff", bg = "none", bold = true },
    },
    nvimtree = {
        NvimTreeRootFolder = { fg = "#ff60ff" }, NvimTreeCursorLine = { bg = "#453e6c" }, NvimTreeGitDirty = { fg = "#e8fe96" }, NvimTreeGitNew = { fg = "#12c78f" },
        NvimTreeSpecialFile = { fg = "#ff84ff" }, NvimTreeGitIgnored = { fg = "#605f6b" }, NvimTreeWindowPicker = { fg = "#fffaf1", bg = "#6b50ff" },
    },
    whichkey = { WhichKeySeparator = { fg = "#605f6b" }, WhichKeyDesc = { fg = "#ecebf0" }, WhichKeyGroup = { fg = "#ff60ff" }, WhichKeyValue = { fg = "#858392" } },
    blankline = { IblScope = { fg = "#6b50ff" } },
    blink = {
        BlinkCmpMenuBorder = { fg = "#6b50ff" }, BlinkCmpDocBorder = { fg = "#4d4c57" }, BlinkCmpSignatureHelpBorder = { fg = "#4d4c57" },
        BlinkCmpLabelMatch = { fg = "#ff60ff", bold = true }, BlinkCmpSignatureHelpActiveParameter = { fg = "#ff60ff" },
    },
    lsp = { DiagnosticHint = { fg = "#68ffd6" }, DiagnosticInfo = { fg = "#00a4ff" }, LspSignatureActiveParameter = { fg = "#201f26", bg = "#ff60ff" }, LspInlayHint = { fg = "#858392" } },
    nvcheatsheet = { NvChAsciiHeader = { fg = "#ff60ff" } },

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
        ["@markup.heading"] = { fg = "#8b75ff", bold = true }, ["@markup.raw"] = { fg = "#12c78f" }, ["@markup.link"] = { fg = "#8b75ff" }, ["@markup.link.label"] = { fg = "#8b75ff" },
        ["@markup.link.url"] = { fg = "#68ffd6" }, ["@markup.list"] = { fg = "#ff60ff" }, ["@markup.quote"] = { fg = "#a2a0ad" },
        ["@comment.todo"] = { fg = "#201f26", bg = "#e8fe96" }, ["@comment.note"] = { fg = "#201f26", bg = "#00a4ff" }, ["@comment.warning"] = { fg = "#201f26", bg = "#ff985a" }, ["@comment.danger"] = { fg = "#201f26", bg = "#ff577d" },
        -- markdown headings, also in render-markdown
        ["@markup.heading.1.markdown"] = { fg = "#ff7f90", bold = true }, RenderMarkdownH1 = { fg = "#ff7f90", bold = true }, RenderMarkdownH1Bg = { bg = "#3f2c35" },
        ["@markup.heading.2.markdown"] = { fg = "#ff73bc", bold = true }, RenderMarkdownH2 = { fg = "#ff73bc", bold = true }, RenderMarkdownH2Bg = { bg = "#3f2b3b" },
        ["@markup.heading.3.markdown"] = { fg = "#ff66e9", bold = true }, RenderMarkdownH3 = { fg = "#ff66e9", bold = true }, RenderMarkdownH3Bg = { bg = "#3f2941" },
        ["@markup.heading.4.markdown"] = { fg = "#e15dff", bold = true }, RenderMarkdownH4 = { fg = "#e15dff", bold = true }, RenderMarkdownH4Bg = { bg = "#3b2844" },
        ["@markup.heading.5.markdown"] = { fg = "#a656ff", bold = true }, RenderMarkdownH5 = { fg = "#a656ff", bold = true }, RenderMarkdownH5Bg = { bg = "#332744" },
        ["@markup.heading.6.markdown"] = { fg = "#6b50ff", bold = true }, RenderMarkdownH6 = { fg = "#6b50ff", bold = true }, RenderMarkdownH6Bg = { bg = "#2a2644" },
        RenderMarkdownCode = { bg = "#19181e" }, RenderMarkdownCodeInline = { fg = "#12c78f", bg = "#2d2c36" }, RenderMarkdownBullet = { fg = "#ff60ff" }, RenderMarkdownDash = { fg = "#3a3943" },
        RenderMarkdownQuote = { fg = "#6b50ff" }, RenderMarkdownTableHead = { fg = "#6b50ff" }, RenderMarkdownTableRow = { fg = "#6b50ff" }, RenderMarkdownLink = { fg = "#8b75ff" },
    },
}

return M

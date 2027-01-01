-- Crush (CharmTone) for NvChad - made by charm-theme. Change it in build.py, not here.
local M = { type = "dark" }

M.base_30 = {
    white = "#ecebf0", darker_black = "#19181e", black = "#201f26", black2 = "#2d2c36", one_bg = "#34333d", one_bg2 = "#3a3943", one_bg3 = "#4d4c57",
    grey = "#605f6b", grey_fg = "#858392", grey_fg2 = "#a2a0ad", light_grey = "#bfbcc8", line = "#3a3943", statusline_bg = "#2d2c36", lightbg = "#3a3943",
    red = "#ff577d", baby_pink = "#ff6daa", pink = "#ff60ff", green = "#12c78f", vibrant_green = "#00ffb2", yellow = "#e8fe96", sun = "#f5ef34",
    orange = "#ff985a", teal = "#68ffd6", cyan = "#00a4ff", seablue = "#00a4ff", purple = "#c259ff",
    blue = "#12c78f", nord_blue = "#12c78f", dark_purple = "#00ffb2", folder_bg = "#12c78f", pmenu_bg = "#0a795c",
}

M.base_16 = {
    base00 = "#201f26", base01 = "#2d2c36", base02 = "#3a3943", base03 = "#4d4c57", base04 = "#bfbcc8", base05 = "#ecebf0", base06 = "#f7f6fb", base07 = "#fffaf1",
    base08 = "#ff577d", base09 = "#ff985a", base0A = "#e8fe96", base0B = "#12c78f", base0C = "#68ffd6", base0D = "#8b75ff", base0E = "#ff84ff", base0F = "#858392",
}

M.polish_hl = {
    defaults = {
        LineNr = { fg = "#605f6b" }, CursorLineNr = { fg = "#12c78f", bold = true }, WinSeparator = { fg = "#3a3943" }, Folded = { fg = "#a2a0ad" },
        Visual = { bg = "#2d514e" }, MatchWord = { fg = "#00ffb2", bg = "#3a3943", bold = true },
        Search = { fg = "#201f26", bg = "#e8fe96" }, IncSearch = { fg = "#201f26", bg = "#00ffb2" }, CurSearch = { fg = "#201f26", bg = "#00ffb2" }, Substitute = { fg = "#201f26", bg = "#00ffb2" },
        PmenuSel = { fg = "#fffaf1", bg = "#0a795c", bold = true }, FloatBorder = { fg = "#0a795c" }, FloatTitle = { fg = "#fffaf1", bg = "#0a795c" },
        Directory = { fg = "#12c78f" }, Title = { fg = "#12c78f", bold = true }, Question = { fg = "#12c78f" }, MoreMsg = { fg = "#12c78f" }, ModeMsg = { fg = "#12c78f" },
        WarningMsg = { fg = "#e8fe96" }, Exception = { fg = "#ff84ff" }, DevIconDefault = { fg = "#a2a0ad" },
        LazyH1 = { fg = "#fffaf1", bg = "#0a795c", bold = true }, LazyH2 = { fg = "#12c78f" }, LazyReasonPlugin = { fg = "#68ffd6" }, LazyNoCond = { fg = "#a2a0ad" },
        NvDashAscii = { fg = "#00ffb2" }, NvDashButtons = { fg = "#bfbcc8" }, NvDashFooter = { fg = "#858392" },
        NvDashFade0 = { fg = "#00a4ff" },
        NvDashFade1 = { fg = "#00acf8" },
        NvDashFade2 = { fg = "#00b4f2" },
        NvDashFade3 = { fg = "#00bceb" },
        NvDashFade4 = { fg = "#00c4e4" },
        NvDashFade5 = { fg = "#00ccde" },
        NvDashFade6 = { fg = "#00d3d7" },
        NvDashFade7 = { fg = "#00dbd0" },
        NvDashFade8 = { fg = "#00e3c9" },
        NvDashFade9 = { fg = "#00ebc3" },
        NvDashFade10 = { fg = "#00f3bc" },
        NvDashFade11 = { fg = "#00fbb5" },
        NvDashFade12 = { fg = "#0affac" },
        NvDashFade13 = { fg = "#1effa0" },
        NvDashFade14 = { fg = "#32ff94" },
        NvDashFade15 = { fg = "#47ff88" },
        NvDashFade16 = { fg = "#5bff7c" },
        NvDashFade17 = { fg = "#6fff70" },
        NvDashFade18 = { fg = "#83ff63" },
        NvDashFade19 = { fg = "#97ff57" },
        NvDashFade20 = { fg = "#abff4b" },
        NvDashFade21 = { fg = "#c0ff3f" },
        NvDashFade22 = { fg = "#d4ff33" },
        NvDashFade23 = { fg = "#e8ff27" },
    },
    -- mode, folder and position are the three stops of the gradient, left to right
    statusline = {
        St_NormalMode = { fg = "#fffaf1", bg = "#0a795c" }, St_NormalModeSep = { fg = "#0a795c" }, St_InsertMode = { bg = "#00ffb2" }, St_InsertModeSep = { fg = "#00ffb2" },
        St_VisualMode = { bg = "#e8fe96" }, St_VisualModeSep = { fg = "#e8fe96" }, St_ReplaceMode = { bg = "#ff577d" }, St_ReplaceModeSep = { fg = "#ff577d" },
        St_cwd_icon = { fg = "#201f26", bg = "#00ffb2" }, St_cwd_sep = { fg = "#00ffb2" },
        St_pos_icon = { fg = "#201f26", bg = "#e8ff27" }, St_pos_sep = { fg = "#e8ff27" }, St_pos_text = { fg = "#e8ff27" },
        St_LspHints = { fg = "#68ffd6" }, St_LspInfo = { fg = "#00a4ff" }, St_LspMsg = { fg = "#a2a0ad" },
    },
    tbline = {
        TbBufOn = { fg = "#12c78f", bold = true }, TbBufOnModified = { fg = "#00ffb2" }, TbBufOffModified = { fg = "#e8fe96" }, TbBufOnClose = { fg = "#a2a0ad" }, TbBufOffClose = { fg = "#605f6b" },
        TbTabOn = { fg = "#fffaf1", bg = "#0a795c", bold = true }, TbTabOff = { fg = "#bfbcc8" }, TbTabCloseBtn = { fg = "#fffaf1", bg = "#0a795c" }, TBTabTitle = { fg = "#fffaf1", bg = "#0a795c" },
        TbThemeToggleBtn = { fg = "#bfbcc8", bg = "#3a3943" }, TbCloseAllBufsBtn = { fg = "#e8ff27", bg = "#3a3943" },
    },
    telescope = {
        TelescopePromptTitle = { fg = "#fffaf1", bg = "#0a795c", bold = true }, TelescopePreviewTitle = { fg = "#201f26", bg = "#00ffb2", bold = true },
        TelescopePromptPrefix = { fg = "#00ffb2" }, TelescopeSelection = { bg = "#2d514e" }, TelescopeMatching = { fg = "#00ffb2", bg = "none", bold = true },
    },
    nvimtree = {
        NvimTreeRootFolder = { fg = "#00ffb2" }, NvimTreeCursorLine = { bg = "#2d514e" }, NvimTreeGitDirty = { fg = "#e8fe96" }, NvimTreeGitNew = { fg = "#12c78f" },
        NvimTreeSpecialFile = { fg = "#68ffd6" }, NvimTreeGitIgnored = { fg = "#605f6b" }, NvimTreeWindowPicker = { fg = "#fffaf1", bg = "#0a795c" },
    },
    whichkey = { WhichKeySeparator = { fg = "#605f6b" }, WhichKeyDesc = { fg = "#ecebf0" }, WhichKeyGroup = { fg = "#00ffb2" }, WhichKeyValue = { fg = "#858392" } },
    blankline = { IblScope = { fg = "#0a795c" } },
    blink = {
        BlinkCmpMenuBorder = { fg = "#0a795c" }, BlinkCmpDocBorder = { fg = "#4d4c57" }, BlinkCmpSignatureHelpBorder = { fg = "#4d4c57" },
        BlinkCmpLabelMatch = { fg = "#00ffb2", bold = true }, BlinkCmpSignatureHelpActiveParameter = { fg = "#00ffb2" },
    },
    lsp = { DiagnosticHint = { fg = "#68ffd6" }, DiagnosticInfo = { fg = "#00a4ff" }, LspSignatureActiveParameter = { fg = "#201f26", bg = "#00ffb2" }, LspInlayHint = { fg = "#858392" } },
    nvcheatsheet = { NvChAsciiHeader = { fg = "#00ffb2" } },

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
        ["@markup.heading"] = { fg = "#12c78f", bold = true }, ["@markup.raw"] = { fg = "#12c78f" }, ["@markup.link"] = { fg = "#8b75ff" }, ["@markup.link.label"] = { fg = "#8b75ff" },
        ["@markup.link.url"] = { fg = "#68ffd6" }, ["@markup.list"] = { fg = "#00ffb2" }, ["@markup.quote"] = { fg = "#a2a0ad" },
        ["@comment.todo"] = { fg = "#201f26", bg = "#e8fe96" }, ["@comment.note"] = { fg = "#201f26", bg = "#00a4ff" }, ["@comment.warning"] = { fg = "#201f26", bg = "#ff985a" }, ["@comment.danger"] = { fg = "#201f26", bg = "#ff577d" },
        -- markdown headings, also in render-markdown
        ["@markup.heading.1.markdown"] = { fg = "#e8ff27", bold = true }, RenderMarkdownH1 = { fg = "#e8ff27", bold = true }, RenderMarkdownH1Bg = { bg = "#3c3e26" },
        ["@markup.heading.2.markdown"] = { fg = "#8bff5f", bold = true }, RenderMarkdownH2 = { fg = "#8bff5f", bold = true }, RenderMarkdownH2Bg = { bg = "#2f3e2e" },
        ["@markup.heading.3.markdown"] = { fg = "#2eff96", bold = true }, RenderMarkdownH3 = { fg = "#2eff96", bold = true }, RenderMarkdownH3Bg = { bg = "#223e36" },
        ["@markup.heading.4.markdown"] = { fg = "#00edc1", bold = true }, RenderMarkdownH4 = { fg = "#00edc1", bold = true }, RenderMarkdownH4Bg = { bg = "#1c3c3c" },
        ["@markup.heading.5.markdown"] = { fg = "#00c8e0", bold = true }, RenderMarkdownH5 = { fg = "#00c8e0", bold = true }, RenderMarkdownH5Bg = { bg = "#1c3740" },
        ["@markup.heading.6.markdown"] = { fg = "#00a4ff", bold = true }, RenderMarkdownH6 = { fg = "#00a4ff", bold = true }, RenderMarkdownH6Bg = { bg = "#1c3244" },
        RenderMarkdownCode = { bg = "#19181e" }, RenderMarkdownCodeInline = { fg = "#12c78f", bg = "#2d2c36" }, RenderMarkdownBullet = { fg = "#00ffb2" }, RenderMarkdownDash = { fg = "#3a3943" },
        RenderMarkdownQuote = { fg = "#0a795c" }, RenderMarkdownTableHead = { fg = "#0a795c" }, RenderMarkdownTableRow = { fg = "#0a795c" }, RenderMarkdownLink = { fg = "#8b75ff" },
    },
}

return M

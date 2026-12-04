vim.opt.background = "dark"
vim.cmd("highlight clear")

if vim.g.syntax_on then
  vim.cmd("syntax reset")
end

local function blend(fg, bg)
  local alpha = tonumber(fg:sub(8, 9), 16) / 255

  local function channel(i)
    local f = tonumber(fg:sub(i, i + 1), 16)
    local b = tonumber(bg:sub(i, i + 1), 16)
    return math.floor(f * alpha + b * (1 - alpha) + 0.5)
  end

  return string.format("#%02x%02x%02x",
    channel(2), channel(4), channel(6))
end

-- Palette
local c = {
  bg           = "#1d1f21",
  bg_alt       = "#161719",
  base0        = "#0d0d0d",
  base1        = "#1b1b1b",
  base2        = "#212121",
  base3        = "#292b2b",
  base4        = "#3f4040",
  base5        = "#5c5e5e",
  base6        = "#757878",
  base7        = "#969896",
  base8        = "#ffffff",
  fg           = "#c5c8c6",
  grey         = "#5a5b5a",
  red          = "#cc6666",
  orange       = "#de935f",
  yellow       = "#f0c674",
  green        = "#b5bd68",
  blue         = "#81a2be",
  dark_blue    = "#41728e",
  magenta      = "#c9b4cf",
  violet       = "#b294bb",
  cyan         = "#8abeb7",
  dark_blue2   = "#5a7185",
  pink         = "#f0a0c0",
  debug        = "#FF00FF",
}

c.git_green = blend("#57F9002C", c.bg)
c.git_red   = blend("#F9001058", c.bg)
c.git_blue  = blend("#00CDF93D", c.bg)

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  hl(group, { link = target })
end

-- Syntax Groups
hl("Comment", { fg = c.grey })
hl("VertSplit", { fg = c.base0 })
hl("Visual", { bg = c.base4 })
hl("Constant", { fg = c.orange })
hl("Function", { fg = c.blue }) -- Function name & class methods
hl("Keyword", { fg = c.blue })
hl("Operator", { fg = c.fg }) -- sizeof, +, *, etc
hl("Type", { fg = c.violet }) -- int, long, char, etc
hl("String", { fg = c.green })
hl("Identifier", { fg = c.violet }) -- Variable names
hl("Number", { fg = c.orange })
hl("Error", { fg = c.red })
hl("WarningMsg", { fg = c.yellow })
hl("Normal", { bg = c.bg, fg = c.fg })
hl("Special", { fg = c.violet }) -- this, Math class, etc
hl("Delimiter", { fg = c.fg })
hl("Structure", { fg = c.violet }) -- struct, union, enum
hl("Statement", { fg = c.violet })
hl("PreProc", { fg = c.violet })
hl("Float", { fg = c.orange, bold = true })
hl("Boolean", { fg = c.orange })
hl("Conditional", { fg = c.violet }) -- if else switch etc
hl("Repeat", { fg = c.violet }) -- for do while etc
hl("Label", { fg = c.violet }) -- case, default ,etc
hl("Exception", { fg = c.violet }) -- try catch throw
hl("StorageClass", { fg = c.violet }) -- static, register, volatile, etc
hl("Todo", { fg = c.fg })

-- Highlight Groups
hl("ColorColumn", { bg = c.base3 })
hl("Cursor", { bg = c.fg, fg = c.bg })
hl("iCursor", { bg = c.yellow, fg = c.bg })
hl("vCursor", { bg = c.blue, fg = c.bg })
hl("rCursor", { bg = c.red, fg = c.bg })
hl("CursorColumn", { bg = c.base3 })
hl("CursorLine", { bg = c.base3 })
hl("Directory", { fg = c.blue })
hl("ErrorMsg", { bg = c.bg, fg = c.red })
link("WinSeparator", "VertSplit")
hl("Folded", { bg = c.base4, fg = c.fg })
hl("FoldColumn", { fg = c.fg })
hl("SignColumn", { fg = c.fg })
hl("LineNr", { fg = c.base4 })
hl("CursorLineNr", { fg = c.blue, bold = true })
hl("MatchParen", { bg = c.base6, fg = c.bg, bold = true })
link("MoreMsg", "Special")
hl("NonText", { fg = c.grey })
hl("Pmenu", { bg = c.base0, fg = c.fg })
hl("PmenuSel", { bg = c.base4 })
hl("PmenuSbar", { bg = c.base0 })
hl("PmenuThumb", { bg = c.base4 })
hl("Question", { fg = c.green })
hl("Search", { bg = c.blue, fg = c.bg, bold = true })
hl("IncSearch", { bg = c.dark_blue2, fg = c.fg, bold = true })
hl("SpecialKey", { fg = c.grey })
hl("SpellBad", { fg = c.red, underline = true })
hl("SpellCap", { fg = c.blue, underline = true })
hl("SpellLocal", { fg = c.violet, underline = true })
hl("SpellRare", { fg = c.cyan, underline = true })
hl("TabLine", { bg = c.bg, fg = c.fg })
hl("TabLineFill", { bg = c.bg, fg = c.fg })
hl("TabLineSel", { bg = c.blue, fg = c.bg })
hl("Title", { fg = c.fg })
hl("WildMenu", { bg = c.base0, fg = c.fg })
hl("EndOfBuffer", { fg = c.bg })

-- Preserve cursor shapes and colors from the original.
vim.opt.guicursor = "n-c:block-Cursor,i:block-iCursor,v:block-vCursor,r:block-rCursor"

-- Treesitter
hl("TSBoolean", { fg = c.red, bold = true })
hl("TSComment", { fg = c.grey })
hl("TSConditional", { fg = c.violet })
hl("TSConstant", { fg = c.red })
hl("TSConstBuiltin", { fg = c.red, bold = true })
hl("TSFunction", { fg = c.blue })
hl("TSInclude", { fg = c.violet })
hl("TSKeyword", { fg = c.violet })
hl("TSKeywordFunction", { fg = c.violet })
hl("TSKeywordOperator", { fg = c.violet })
hl("TSKeywordReturn", { fg = c.violet })
hl("TSMethod", { fg = c.blue })
hl("TSNumber", { fg = c.red, bold = true })
hl("TSOperator", { fg = c.fg })
hl("TSParameter", { fg = c.fg })
hl("TSProperty", { fg = c.orange })
hl("TSPunctDelimiter", { fg = c.fg })
hl("TSPunctBracket", { fg = c.fg })
hl("TSPunctSpecial", { fg = c.red })
hl("TSRepeat", { fg = c.violet })
hl("TSString", { fg = c.green })
hl("TSType", { fg = c.yellow })
hl("TSTypeBuiltin", { fg = c.violet })
hl("TSVariable", { fg = c.fg })
hl("TSVariableBuiltin", { fg = c.violet })

-- Modern Tree-sitter captures (Neovim 0.10+).
link("@boolean", "TSBoolean")
link("@comment", "TSComment")
link("@keyword.conditional", "TSConditional")
link("@constant", "TSConstant")
link("@constant.builtin", "TSConstBuiltin")
link("@function", "TSFunction")
link("@keyword.import", "TSInclude")
link("@keyword", "TSKeyword")
link("@keyword.function", "TSKeywordFunction")
link("@keyword.operator", "TSKeywordOperator")
link("@keyword.return", "TSKeywordReturn")
link("@function.method", "TSMethod")
link("@number", "TSNumber")
link("@operator", "TSOperator")
link("@variable.parameter", "TSParameter")
link("@property", "TSProperty")
link("@punctuation.delimiter", "TSPunctDelimiter")
link("@punctuation.bracket", "TSPunctBracket")
link("@punctuation.special", "TSPunctSpecial")
link("@keyword.repeat", "TSRepeat")
link("@string", "TSString")
link("@type", "TSType")
link("@type.builtin", "TSTypeBuiltin")
link("@variable", "TSVariable")
link("@variable.builtin", "TSVariableBuiltin")

-- HTML
link("htmlLink", "Underlined")

-- Git
hl("diffAdded",      { fg = c.green })
hl("diffRemoved",    { fg = c.red })
hl("DiffAdd",        { bg = c.git_green })
hl("DiffChange",     { bg = c.git_blue })
hl("DiffDelete",     { bg = c.git_red })
hl("DiffText",       { bg = c.git_blue })
hl("GitSignsAdd",    { fg = c.green })
hl("GitSignsChange", { fg = c.blue })
hl("GitSignsDelete", { fg = c.red })
hl("GitSignsAddInline",      { bg = c.git_green })
hl("GitSignsAddLnInline",    { bg = c.git_green })
hl("GitSignsChangeInline",   { bg = c.git_blue })
hl("GitSignsChangeLnInline", { bg = c.git_blue })
hl("GitSignsDeleteInline",   { bg = c.git_red })
hl("GitSignsDeleteLnInline", { bg = c.git_red })

-- Global Statusline / WinBar
hl("StatusLine", { bg = c.base0, fg = c.fg })
hl("StatusLineNC", { bg = c.bg, fg = c.fg })
hl("StatusLineNameError", { bg = c.base0, fg = "#ff8484" })
hl("StatusLineNameWarning", { bg = c.base0, fg = "#ffcc5c" })
hl("StatusLine2", { bg = c.base0, fg = c.fg })
hl("StatusLineModeNormal", { bg = c.green, fg = c.base0, bold = true })
hl("StatusLineModePending", { bg = c.yellow, fg = c.base0, bold = true })
hl("StatusLineModeInsert", { bg = c.yellow, fg = c.base0, bold = true })
hl("StatusLineModeVisual", { bg = c.blue, fg = c.base0, bold = true })
hl("StatusLineModeVLine", { bg = c.blue, fg = c.base0, bold = true })
hl("StatusLineModeVBlock", { bg = c.blue, fg = c.base0, bold = true })
hl("StatusLineModeSelect", { bg = c.fg, fg = c.base0, bold = true })
hl("StatusLineModeSLine", { bg = c.fg, fg = c.base0, bold = true })
hl("StatusLineModeSBlock", { bg = c.fg, fg = c.base0, bold = true })
hl("StatusLineModeReplace", { bg = c.red, fg = c.base0, bold = true })
hl("StatusLineModeVReplace", { bg = c.red, fg = c.base0, bold = true })
hl("StatusLineModeCommand", { bg = c.violet, fg = c.base0, bold = true })
hl("StatusLineModeEx", { bg = c.violet, fg = c.base0, bold = true })
hl("StatusLineModeShell", { bg = c.base7, fg = c.base0, bold = true })
hl("StatusLineModeTerminal", { bg = c.base7, fg = c.base0, bold = true })
hl("StatusLineGitAdd", { fg = c.green, bg = c.base0 })
hl("StatusLineGitDelete", { fg = c.red, bg = c.base0 })
hl("StatusLineGitChange", { fg = c.blue, bg = c.base0 })
hl("StatusLineError", { fg = c.bg, bg = "#ff8484" })
hl("StatusLineWarn", { fg = c.bg, bg = "#ffcc5c" })
hl("StatusLineInfo", { fg = c.bg, bg = "#53a7f3" })
hl("StatusLineHint", { fg = c.bg, bg = "#4ccdd4" })
hl("WinBar", { fg = "#d3d7cf", bold = true })
hl("WinBarNC", { fg = "#999999", bold = true })
hl("WinBarLocation", { fg = "#999999" })
hl("WinBarNameError", { fg = "#ff8484", bold = true })
hl("WinBarNameWarning", { fg = "#ffcc5c", bold = true })

-- Neovim LSP
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.cyan })
hl("DiagnosticUnderlineError", { fg = c.red, underline = true })
hl("DiagnosticUnderlineWarn", { fg = c.yellow, underline = true })
hl("DiagnosticUnderlineInfo", { fg = c.blue, underline = true })
hl("DiagnosticUnderlineHint", { fg = c.cyan, underline = true })
hl("DiagnosticVirtualTextError", { fg = c.red })
hl("DiagnosticVirtualTextWarn", { fg = c.yellow })
hl("DiagnosticVirtualTextInfo", { fg = c.blue })
hl("DiagnosticVirtualTextHint", { fg = c.cyan })

-- airblade/vim-gitgutter
hl("GitGutterAdd", { fg = c.green })
hl("GitGutterChange", { fg = c.red })
hl("GitGutterDelete", { fg = c.blue })

-- hrsh7th/nvim-cmp
hl("CmpItemAbbrDeprecated", { fg = c.red })
hl("CmpItemAbbrMatch", { fg = c.yellow, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.yellow, bold = true })
hl("CmpItemKindDefault", { fg = c.violet })

-- lukas-reineke/indent-blankline
hl("IndentBlanklineChar", { fg = c.base4 })
hl("IndentBlanklineContextChar", { fg = c.base6, nocombine = true })

-- folke/todo-comments
hl("CommentYellow", { fg = c.yellow, bold = true })
hl("CommentRed", { fg = c.red, bold = true })
hl("CommentBlue", { fg = c.blue, bold = true })
hl("CommentCyan", { fg = c.cyan, bold = true })
hl("CommentPurple", { fg = c.violet, bold = true })
hl("CommentGreen", { fg = c.green, bold = true })
hl("CommentWhite", { fg = c.fg, bold = true })

-- nvim-telescope/telescope
hl("TelescopeTitle", { bold = true })
hl("TelescopeSelection", { bg = c.base4, fg = c.fg })
hl("TelescopeMatching", { fg = c.yellow, bold = true })
hl("TelescopeMultiSelection", { fg = c.violet, bold = true })

-- easymotion/vim-easymotion
hl("EasyMotionTargetDefault", { fg = c.yellow })
hl("EasyMotionShadeDefault", { fg = c.grey })
hl("EasyMotionTarget2FirstDefault", { fg = c.yellow })
hl("EasyMotionTarget2SecondDefault", { fg = c.blue })

-- voldikss/vim-floaterm
hl("FloatermBorder", { bg = c.bg, fg = c.fg })

-- vim-sneak
link("Sneak", "Search")

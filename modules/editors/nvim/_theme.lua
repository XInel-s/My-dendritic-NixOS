-- Terminal colors: highlights use cterm numbers 0-15, which are your terminal's palette.
--   0 black  1 red  2 green  3 yellow  4 blue  5 magenta  6 cyan  7 white/gray
--   8-15 are the bright versions (8 = bright black, usually the dim gray)
vim.opt.termguicolors = false
vim.opt.background = "dark"

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end
local NONE = "NONE"

-- base (transparent background = the terminal's own)
hl("Normal",       { ctermfg = NONE, ctermbg = NONE })
hl("NormalFloat",  { ctermfg = NONE, ctermbg = NONE })
hl("FloatBorder",  { ctermfg = 8 })
hl("CursorLine",   { ctermbg = 8 })
hl("CursorLineNr", { ctermfg = 7, bold = true })
hl("LineNr",       { ctermfg = 8 })
hl("SignColumn",   { ctermbg = NONE })
hl("WinSeparator", { ctermfg = 8 })
hl("EndOfBuffer",  { ctermfg = 8 })
hl("NonText",      { ctermfg = 8 })

-- selection and search
hl("Visual",       { ctermfg = 0, ctermbg = 7 })
hl("Search",       { ctermfg = 0, ctermbg = 3 })
hl("IncSearch",    { ctermfg = 0, ctermbg = 1 })
hl("MatchParen",   { ctermfg = 3, bold = true })

-- status line, menus
hl("StatusLine",   { ctermfg = 0, ctermbg = 7 })
hl("StatusLineNC", { ctermfg = 7, ctermbg = 8 })
hl("Pmenu",        { ctermfg = 7, ctermbg = 8 })
hl("PmenuSel",     { ctermfg = 0, ctermbg = 7 })

-- syntax
hl("Comment",      { ctermfg = 8 })
hl("String",       { ctermfg = 5 })
hl("Number",       { ctermfg = 6 })
hl("Constant",     { ctermfg = 6 })
hl("Function",     { ctermfg = 4 })
hl("Identifier",   { ctermfg = NONE })
hl("Statement",    { ctermfg = 1 })
hl("Keyword",      { ctermfg = 1 })
hl("Type",         { ctermfg = 3 })
hl("PreProc",      { ctermfg = 5 })
hl("Special",      { ctermfg = 6 })
hl("Directory",    { ctermfg = 4 })
hl("Error",        { ctermfg = 0, ctermbg = 1 })
hl("Todo",         { ctermfg = 0, ctermbg = 3 })

-- diagnostics
hl("DiagnosticError", { ctermfg = 1 })
hl("DiagnosticWarn",  { ctermfg = 3 })
hl("DiagnosticInfo",  { ctermfg = 4 })
hl("DiagnosticHint",  { ctermfg = 6 })

-- git signs
hl("GitSignsAdd",    { ctermfg = 2 })
hl("GitSignsChange", { ctermfg = 3 })
hl("GitSignsDelete", { ctermfg = 1 })

-- explorer
hl("NvimTreeFolderName",     { ctermfg = 4 })
hl("NvimTreeOpenedFolderName", { ctermfg = 4, bold = true })
hl("NvimTreeRootFolder",     { ctermfg = 5, bold = true })
hl("NvimTreeIndentMarker",   { ctermfg = 8 })

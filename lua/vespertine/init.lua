local M = {}

local function highlights(p)
  local hl = {
    -- Editor
    Normal = { fg = p.fg, bg = p.bg },
    NormalFloat = { fg = p.fg, bg = p.bg_float },
    FloatBorder = { fg = p.border, bg = p.bg_float },
    FloatTitle = { fg = p.pink, bg = p.bg_float, bold = true },
    FloatFooter = { fg = p.fg_muted, bg = p.bg_float },
    Cursor = { fg = p.bg, bg = p.cursor },
    TermCursor = { link = "Cursor" },
    CursorLine = { bg = p.bg_highlight },
    CursorColumn = { link = "CursorLine" },
    ColorColumn = { link = "CursorLine" },
    LineNr = { fg = p.line_number },
    CursorLineNr = { fg = p.pink, bold = true },
    SignColumn = { fg = p.line_number },
    FoldColumn = { fg = p.line_number },
    Folded = { fg = p.fg_muted, bg = p.bg_highlight },
    Conceal = { fg = p.fg_muted },
    Directory = { fg = p.blue },
    EndOfBuffer = { fg = p.indent },
    NonText = { fg = p.line_number },
    Whitespace = { fg = p.indent },
    SpecialKey = { fg = p.line_number },
    WinSeparator = { fg = p.border },
    Visual = { bg = p.bg_selection },
    MatchParen = { bg = p.match_bg, bold = true },
    Search = { fg = p.search_fg, bg = p.search_bg },
    CurSearch = { fg = p.search_current_fg, bg = p.search_current_bg },
    IncSearch = { link = "CurSearch" },
    Substitute = { link = "CurSearch" },
    Pmenu = { fg = p.fg, bg = p.bg_popup },
    PmenuSel = { bg = p.bg_selection, bold = true },
    PmenuMatch = { fg = p.pink, bold = true },
    PmenuMatchSel = { fg = p.pink, bold = true },
    PmenuSbar = { bg = p.bg_popup },
    PmenuThumb = { bg = p.border },
    QuickFixLine = { bg = p.bg_selection },
    StatusLine = { fg = p.fg_secondary, bg = p.bg_sidebar },
    StatusLineNC = { fg = p.fg_muted, bg = p.bg_sidebar },
    TabLine = { fg = p.fg_muted, bg = p.bg_sidebar },
    TabLineFill = { bg = p.bg_deep },
    TabLineSel = { fg = p.pink, bg = p.bg, bold = true },
    WinBar = { fg = p.fg_secondary, bold = true },
    WinBarNC = { fg = p.fg_muted },
    Title = { fg = p.pink, bold = true },
    ModeMsg = { fg = p.fg_secondary, bold = true },
    MoreMsg = { fg = p.cyan },
    Question = { fg = p.cyan },
    ErrorMsg = { fg = p.error },
    WarningMsg = { fg = p.warning },
    SpellBad = { sp = p.spell_bad, undercurl = true },
    SpellCap = { sp = p.spell_cap, undercurl = true },
    SpellRare = { sp = p.spell_rare, undercurl = true },
    SpellLocal = { sp = p.spell_local, undercurl = true },

    -- Syntax
    Comment = { fg = p.comment, italic = true },
    Constant = { fg = p.constant },
    String = { fg = p.string },
    Character = { fg = p.character },
    Number = { fg = p.number },
    Boolean = { fg = p.boolean },
    Identifier = { fg = p.variable },
    Function = { fg = p.function_name },
    Statement = { fg = p.keyword },
    Conditional = { fg = p.conditional },
    Repeat = { fg = p.repeat_keyword },
    Label = { fg = p.label },
    Operator = { fg = p.operator },
    Keyword = { fg = p.keyword },
    Exception = { fg = p.exception },
    PreProc = { fg = p.preprocessor },
    Type = { fg = p.type },
    Special = { fg = p.special },
    SpecialChar = { fg = p.escape },
    Tag = { fg = p.tag },
    Delimiter = { fg = p.delimiter },
    Underlined = { fg = p.cyan, underline = true },
    Error = { fg = p.error },
    Todo = { fg = p.todo, bold = true },

    -- Treesitter; LSP semantic tokens link here by default
    ["@variable"] = { fg = p.variable },
    ["@variable.builtin"] = { fg = p.constant_builtin },
    ["@variable.parameter"] = { fg = p.parameter },
    ["@variable.parameter.builtin"] = { fg = p.parameter },
    ["@variable.member"] = { fg = p.field },
    ["@property"] = { fg = p.property },
    ["@constant.builtin"] = { fg = p.constant_builtin },
    ["@module"] = { fg = p.module },
    ["@module.builtin"] = { fg = p.module },
    ["@type.builtin"] = { fg = p.type_builtin },
    ["@constructor"] = { fg = p.constructor },
    ["@constructor.lua"] = { fg = p.punctuation }, -- table braces
    ["@function.builtin"] = { fg = p.function_builtin },
    ["@function.macro"] = { fg = p.function_macro },
    ["@function.method"] = { fg = p.method },
    ["@keyword.directive"] = { fg = p.preprocessor },
    ["@keyword.exception"] = { fg = p.exception },
    ["@string.escape"] = { fg = p.escape },
    ["@string.regexp"] = { fg = p.regex },
    ["@punctuation"] = { fg = p.punctuation },
    ["@attribute"] = { fg = p.attribute },
    ["@attribute.builtin"] = { fg = p.attribute },
    ["@tag"] = { fg = p.tag },
    ["@tag.builtin"] = { fg = p.tag },
    ["@tag.attribute"] = { fg = p.attribute },
    ["@tag.delimiter"] = { fg = p.delimiter },
    ["@comment.error"] = { fg = p.error, bold = true },
    ["@comment.warning"] = { fg = p.warning, bold = true },
    ["@comment.todo"] = { fg = p.todo, bold = true },
    ["@comment.note"] = { fg = p.note, bold = true },
    ["@markup.raw"] = { fg = p.string },
    ["@markup.link"] = { fg = p.cyan },
    ["@markup.list.checked"] = { fg = p.ok },
    ["@markup.list.unchecked"] = { fg = p.fg_muted },
    ["@markup.quote"] = { fg = p.fg_muted, italic = true },
    ["@lsp.type.typeParameter"] = { fg = p.type_parameter },
    ["@lsp.mod.deprecated"] = { sp = p.deprecated, strikethrough = true },

    -- LSP and diagnostics
    LspReferenceText = { bg = p.match_bg },
    LspReferenceRead = { link = "LspReferenceText" },
    LspReferenceWrite = { link = "LspReferenceText" },
    LspInlayHint = { fg = p.fg_muted, bg = p.inlay_bg },
    LspCodeLens = { fg = p.fg_muted },
    LspSignatureActiveParameter = { bg = p.bg_selection, bold = true },
    DiagnosticDeprecated = { sp = p.deprecated, strikethrough = true },
    DiagnosticUnnecessary = { fg = p.fg_muted },

    -- Diff and git
    DiffAdd = { bg = p.diff_add_bg },
    DiffDelete = { bg = p.diff_delete_bg },
    DiffChange = { bg = p.diff_change_bg },
    DiffText = { bg = p.diff_text_bg },
    Added = { fg = p.git_add },
    Changed = { fg = p.git_change },
    Removed = { fg = p.git_delete },
  }

  for name, role in pairs({ Error = "error", Warn = "warning", Info = "info", Hint = "hint", Ok = "ok" }) do
    hl["Diagnostic" .. name] = { fg = p[role] }
    hl["DiagnosticUnderline" .. name] = { sp = p[role], undercurl = true }
  end
  hl.DiagnosticVirtualTextError = { fg = p.error, bg = p.error_bg }
  hl.DiagnosticVirtualTextWarn = { fg = p.warning, bg = p.warn_bg }
  hl.DiagnosticVirtualTextInfo = { fg = p.info, bg = p.info_bg }
  hl.DiagnosticVirtualTextHint = { fg = p.hint, bg = p.hint_bg }

  for i, color in ipairs({ p.pink, p.cyan, p.purple, p.orange, p.green, p.blue }) do
    hl["@markup.heading." .. i] = { fg = color, bold = true }
  end
  return hl
end

--- @param mode? "dark"|"light" defaults to 'background'
function M.load(mode)
  -- Clears colors_name too, so setting 'background' does not reload the colorscheme.
  vim.cmd("highlight clear")
  vim.o.termguicolors = true
  if mode then
    vim.o.background = mode
  end
  -- One name for every entry point, so toggling 'background' switches mode.
  vim.g.colors_name = "vespertine"

  local p = require("vespertine.palette")[vim.o.background]
  for group, spec in pairs(highlights(p)) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  for i = 0, 15 do
    vim.g["terminal_color_" .. i] = p.terminal[i]
  end
end

return M

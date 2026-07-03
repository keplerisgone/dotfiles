vim.cmd.highlight 'clear'

if vim.fn.exists 'syntax_on' then vim.cmd.syntax 'reset' end

vim.g.colors_name = 'red-zaku'
vim.o.termguicolors = true

local c = {
  bg = '#14090B',
  fg = '#F2D7D2',
  cursor = '#FF4D6D',
  selection = '#5A1A22',
  black = '#1A0D10',
  red = '#B4242B',
  green = '#8FA66A',
  yellow = '#D6A84F',
  blue = '#7E8DA5',
  magenta = '#D9445F',
  cyan = '#6FA7A1',
  white = '#D8C7C3',
  bright_black = '#604149',
  bright_red = '#F04B4F',
  bright_green = '#B4C783',
  bright_yellow = '#F0C86A',
  bright_blue = '#A5B4CC',
  bright_magenta = '#FF6B8A',
  bright_cyan = '#8EC6BE',
  bright_white = '#FFF1EB',
}

local ui = {
  bg_alt = '#1A0D10',
  bg_soft = '#231014',
  bg_float = '#1E0D11',
  line = '#2A1217',
  line_bright = '#3B181F',
  muted = '#9B7571',
  subtle = '#C8A9A4',
  error = c.bright_red,
  warn = c.bright_yellow,
  info = c.bright_blue,
  hint = c.bright_cyan,
}

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

local groups = {
  Normal = { fg = c.fg, bg = c.bg },
  NormalNC = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = ui.bg_float },
  FloatBorder = { fg = c.red, bg = ui.bg_float },
  FloatTitle = { fg = c.bright_magenta, bg = ui.bg_float, bold = true },
  ColorColumn = { bg = ui.bg_soft },
  Conceal = { fg = c.bright_black },
  Cursor = { fg = c.bg, bg = c.cursor },
  lCursor = { fg = c.bg, bg = c.cursor },
  CursorIM = { fg = c.bg, bg = c.cursor },
  CursorColumn = { bg = ui.bg_alt },
  CursorLine = { bg = ui.bg_alt },
  CursorLineNr = { fg = c.bright_magenta, bg = ui.bg_alt, bold = true },
  Directory = { fg = c.bright_blue },
  EndOfBuffer = { fg = c.bg },
  ErrorMsg = { fg = ui.error, bold = true },
  FoldColumn = { fg = c.bright_black, bg = c.bg },
  Folded = { fg = ui.subtle, bg = ui.bg_soft },
  IncSearch = { fg = c.bg, bg = c.bright_yellow },
  Substitute = { fg = c.bg, bg = c.bright_magenta },
  LineNr = { fg = c.bright_black },
  MatchParen = { fg = c.bright_yellow, bg = ui.line_bright, bold = true },
  ModeMsg = { fg = c.bright_green, bold = true },
  MoreMsg = { fg = c.bright_green },
  NonText = { fg = c.bright_black },
  Pmenu = { fg = c.fg, bg = ui.bg_float },
  PmenuSbar = { bg = ui.line },
  PmenuSel = { fg = c.bright_white, bg = c.red },
  PmenuThumb = { bg = c.bright_black },
  Question = { fg = c.bright_green },
  QuickFixLine = { bg = ui.bg_soft, bold = true },
  Search = { fg = c.bg, bg = c.yellow },
  SignColumn = { fg = c.bright_black, bg = c.bg },
  SpecialKey = { fg = c.bright_black },
  SpellBad = { sp = ui.error, undercurl = true },
  SpellCap = { sp = ui.info, undercurl = true },
  SpellLocal = { sp = ui.hint, undercurl = true },
  SpellRare = { sp = ui.warn, undercurl = true },
  StatusLine = { fg = c.bright_white, bg = ui.line_bright },
  StatusLineNC = { fg = ui.muted, bg = ui.bg_soft },
  TabLine = { fg = ui.muted, bg = ui.bg_soft },
  TabLineFill = { bg = c.bg },
  TabLineSel = { fg = c.bright_white, bg = c.red, bold = true },
  Title = { fg = c.bright_magenta, bold = true },
  Visual = { fg = c.bright_white, bg = c.selection },
  VisualNOS = { bg = c.selection },
  WarningMsg = { fg = ui.warn },
  Whitespace = { fg = c.bright_black },
  WildMenu = { fg = c.bg, bg = c.bright_magenta },
  WinBar = { fg = c.fg, bg = c.bg },
  WinBarNC = { fg = ui.muted, bg = c.bg },
  WinSeparator = { fg = ui.line_bright },

  Comment = { fg = ui.muted },
  Constant = { fg = c.bright_magenta },
  String = { fg = c.bright_green },
  Character = { fg = c.bright_green },
  Number = { fg = c.bright_yellow },
  Boolean = { fg = c.bright_magenta },
  Float = { fg = c.bright_yellow },
  Identifier = { fg = c.fg },
  Function = { fg = c.bright_red },
  Statement = { fg = c.magenta },
  Conditional = { fg = c.magenta },
  Repeat = { fg = c.magenta },
  Label = { fg = c.bright_magenta },
  Operator = { fg = c.bright_cyan },
  Keyword = { fg = c.bright_red },
  Exception = { fg = c.bright_red },
  PreProc = { fg = c.bright_magenta },
  Include = { fg = c.bright_magenta },
  Define = { fg = c.bright_magenta },
  Macro = { fg = c.bright_magenta },
  PreCondit = { fg = c.bright_magenta },
  Type = { fg = c.bright_blue },
  StorageClass = { fg = c.yellow },
  Structure = { fg = c.bright_blue },
  Typedef = { fg = c.bright_blue },
  Special = { fg = c.bright_cyan },
  SpecialChar = { fg = c.bright_cyan },
  Tag = { fg = c.bright_red },
  Delimiter = { fg = ui.subtle },
  SpecialComment = { fg = ui.muted },
  Debug = { fg = ui.error },
  Underlined = { fg = c.bright_cyan, underline = true },
  Ignore = { fg = c.bright_black },
  Error = { fg = ui.error },
  Todo = { fg = c.bg, bg = c.bright_yellow, bold = true },

  Added = { fg = c.bright_green },
  Changed = { fg = c.bright_yellow },
  Removed = { fg = c.bright_red },
  DiffAdd = { fg = c.bright_green, bg = '#1F2617' },
  DiffChange = { fg = c.bright_yellow, bg = '#2A2114' },
  DiffDelete = { fg = c.bright_red, bg = '#2B1014' },
  DiffText = { fg = c.bright_white, bg = '#4A1A22', bold = true },

  DiagnosticError = { fg = ui.error },
  DiagnosticWarn = { fg = ui.warn },
  DiagnosticInfo = { fg = ui.info },
  DiagnosticHint = { fg = ui.hint },
  DiagnosticOk = { fg = c.bright_green },
  DiagnosticUnderlineError = { sp = ui.error, undercurl = true },
  DiagnosticUnderlineWarn = { sp = ui.warn, undercurl = true },
  DiagnosticUnderlineInfo = { sp = ui.info, undercurl = true },
  DiagnosticUnderlineHint = { sp = ui.hint, undercurl = true },
  DiagnosticVirtualTextError = { fg = ui.error, bg = '#2B1014' },
  DiagnosticVirtualTextWarn = { fg = ui.warn, bg = '#2A2114' },
  DiagnosticVirtualTextInfo = { fg = ui.info, bg = '#171B24' },
  DiagnosticVirtualTextHint = { fg = ui.hint, bg = '#14211F' },

  GitSignsAdd = { fg = c.bright_green },
  GitSignsChange = { fg = c.bright_yellow },
  GitSignsDelete = { fg = c.bright_red },

  TelescopeBorder = { fg = c.red, bg = ui.bg_float },
  TelescopeNormal = { fg = c.fg, bg = ui.bg_float },
  TelescopePromptBorder = { fg = c.bright_magenta, bg = ui.bg_float },
  TelescopePromptNormal = { fg = c.fg, bg = ui.bg_float },
  TelescopePromptPrefix = { fg = c.bright_magenta },
  TelescopePromptTitle = { fg = c.bg, bg = c.bright_magenta, bold = true },
  TelescopePreviewTitle = { fg = c.bg, bg = c.bright_blue, bold = true },
  TelescopeResultsTitle = { fg = c.bg, bg = c.red, bold = true },
  TelescopeSelection = { fg = c.bright_white, bg = c.selection },
  TelescopeSelectionCaret = { fg = c.cursor, bg = c.selection },
  TelescopeMatching = { fg = c.bright_yellow, bold = true },

  MiniStatuslineModeNormal = { fg = c.bg, bg = c.bright_red, bold = true },
  MiniStatuslineModeInsert = { fg = c.bg, bg = c.bright_green, bold = true },
  MiniStatuslineModeVisual = { fg = c.bg, bg = c.bright_magenta, bold = true },
  MiniStatuslineModeReplace = { fg = c.bg, bg = c.bright_yellow, bold = true },
  MiniStatuslineModeCommand = { fg = c.bg, bg = c.bright_cyan, bold = true },
  MiniStatuslineModeOther = { fg = c.bg, bg = c.bright_blue, bold = true },
  MiniStatuslineDevinfo = { fg = ui.subtle, bg = ui.line_bright },
  MiniStatuslineFilename = { fg = c.fg, bg = ui.bg_soft },
  MiniStatuslineFileinfo = { fg = ui.subtle, bg = ui.line_bright },
  MiniStatuslineInactive = { fg = ui.muted, bg = ui.bg_soft },
}

for group, opts in pairs(groups) do
  hl(group, opts)
end

local links = {
  ['@attribute'] = 'PreProc',
  ['@boolean'] = 'Boolean',
  ['@character'] = 'Character',
  ['@comment'] = 'Comment',
  ['@constant'] = 'Constant',
  ['@constructor'] = 'Function',
  ['@function'] = 'Function',
  ['@function.builtin'] = 'Special',
  ['@keyword'] = 'Keyword',
  ['@keyword.function'] = 'Keyword',
  ['@keyword.operator'] = 'Operator',
  ['@label'] = 'Label',
  ['@markup.heading'] = 'Title',
  ['@markup.link'] = 'Underlined',
  ['@markup.raw'] = 'String',
  ['@module'] = 'Identifier',
  ['@number'] = 'Number',
  ['@operator'] = 'Operator',
  ['@property'] = 'Identifier',
  ['@punctuation'] = 'Delimiter',
  ['@string'] = 'String',
  ['@tag'] = 'Tag',
  ['@type'] = 'Type',
  ['@variable'] = 'Identifier',
  ['@variable.builtin'] = 'Special',
  LspReferenceRead = 'CursorLine',
  LspReferenceText = 'CursorLine',
  LspReferenceWrite = 'CursorLine',
}

for group, target in pairs(links) do
  hl(group, { link = target })
end

vim.g.terminal_color_0 = c.black
vim.g.terminal_color_1 = c.red
vim.g.terminal_color_2 = c.green
vim.g.terminal_color_3 = c.yellow
vim.g.terminal_color_4 = c.blue
vim.g.terminal_color_5 = c.magenta
vim.g.terminal_color_6 = c.cyan
vim.g.terminal_color_7 = c.white
vim.g.terminal_color_8 = c.bright_black
vim.g.terminal_color_9 = c.bright_red
vim.g.terminal_color_10 = c.bright_green
vim.g.terminal_color_11 = c.bright_yellow
vim.g.terminal_color_12 = c.bright_blue
vim.g.terminal_color_13 = c.bright_magenta
vim.g.terminal_color_14 = c.bright_cyan
vim.g.terminal_color_15 = c.bright_white

local M = {}
M.colors = {
  bg = "#272822",
  fg = "#E8E8E3",
  yellow = "#E6DB74",
  cyan = "#66d9ef",
  green = "#A6E22D",
  orange = "#FD9720",
  purple = "#ae81ff",
  magenta = "#F92772",
  blue = "#66d9ef",
  red = "#e73c50",
  grey = "#75715E",

  -- Additional colors from vim version
  white = "#E8E8E3",
  white2 = "#d8d8d3",
  black = "#272822",
  lightblack = "#2D2E27",
  lightblack2 = "#383a3e",
  lightblack3 = "#3f4145",
  darkblack = "#211F1C",
  br_grey = "#a1a29c",
  lightgrey = "#575b61",
  darkgrey = "#64645e",
  warmgrey = "#75715E",
  pink = "#F92772",
  aqua = "#66d9ef",
  purered = "#ff0000",
  darkred = "#5f0000",

  -- Diff colors
  addfg = "#d7ffaf",
  addbg = "#5f875f",
  delfg = "#ff8b8b",
  delbg = "#f75f5f",
  changefg = "#d7d7ff",
  changebg = "#5f5f87",

  -- Bright colors
  br_green = "#9EC400",
  br_yellow = "#E7C547",
  br_blue = "#7AA6DA",
  br_purple = "#B77EE0",
  br_cyan = "#54CED6",
  br_white = "#FFFFFF",
}

M.highlights = {
  -- Editor
  Normal = { fg = M.colors.white, bg = M.colors.black },
  ColorColumn = { bg = M.colors.lightblack },
  Conceal = { fg = M.colors.grey },
  Cursor = { fg = M.colors.black, bg = M.colors.white },
  CursorColumn = { bg = M.colors.lightblack2 },
  CursorLine = { bg = M.colors.lightblack2 },
  NonText = { fg = M.colors.lightgrey },
  Visual = { bg = M.colors.lightgrey },
  Search = { fg = M.colors.black, bg = M.colors.yellow },
  MatchParen = { fg = M.colors.purple, bold = true },
  Question = { fg = M.colors.yellow },
  ModeMsg = { fg = M.colors.yellow },
  MoreMsg = { fg = M.colors.yellow },
  ErrorMsg = { fg = M.colors.black, bg = M.colors.red, standout = true },
  WarningMsg = { fg = M.colors.red },
  VertSplit = { fg = M.colors.darkgrey, bg = M.colors.darkblack },
  WinSeparator = { fg = M.colors.darkgrey, bg = M.colors.darkblack },

  -- Line numbers
  LineNr = { fg = M.colors.grey, bg = M.colors.lightblack },
  CursorLineNr = { fg = M.colors.orange, bg = M.colors.lightblack },
  SignColumn = { bg = M.colors.lightblack },

  -- Statusline
  StatusLine = { fg = M.colors.black, bg = M.colors.lightgrey },
  StatusLineNC = { fg = M.colors.lightgrey, bg = M.colors.darkblack },
  TabLine = { fg = M.colors.lightgrey, bg = M.colors.lightblack },
  TabLineSel = { fg = M.colors.darkblack, bg = M.colors.warmgrey, bold = true },
  TabLineFill = { bg = M.colors.lightblack },

  -- Spell
  SpellBad = { fg = M.colors.red, undercurl = true },
  SpellCap = { fg = M.colors.purple, underline = true },
  SpellRare = { fg = M.colors.aqua, underline = true },
  SpellLocal = { fg = M.colors.pink, underline = true },

  -- Misc
  SpecialKey = { fg = M.colors.pink },
  Title = { fg = M.colors.yellow },
  Directory = { fg = M.colors.aqua },

  -- Diff
  DiffAdd = { fg = M.colors.addfg, bg = M.colors.addbg },
  DiffDelete = { fg = M.colors.delfg, bg = M.colors.delbg },
  DiffChange = { fg = M.colors.changefg, bg = M.colors.changebg },
  DiffText = { fg = M.colors.black, bg = M.colors.aqua },

  -- Folding
  Folded = { fg = M.colors.warmgrey, bg = M.colors.darkblack },
  FoldColumn = { bg = M.colors.darkblack },

  -- Popup menu
  Pmenu = { fg = M.colors.white2, bg = M.colors.darkblack },
  PmenuSel = { fg = M.colors.aqua, bg = M.colors.darkblack, reverse = true, bold = true },
  PmenuThumb = { fg = M.colors.lightblack, bg = M.colors.grey },

  -- Floating
  NormalFloat = { fg = M.colors.white2, bg = M.colors.darkblack },

  -- Terminal
  TermCursor = { fg = M.colors.black, bg = M.colors.white },
  TermCursorNC = { fg = M.colors.black, bg = M.colors.white },
  EndOfBuffer = { fg = M.colors.black },

  -- Generic Syntax Highlighting (matching vim exactly)
  Constant = { fg = M.colors.purple },
  Number = { fg = M.colors.purple },
  Float = { fg = M.colors.purple },
  Boolean = { fg = M.colors.purple },
  Character = { fg = M.colors.yellow },
  String = { fg = M.colors.yellow },

  Type = { fg = M.colors.aqua },
  Structure = { fg = M.colors.aqua },
  StorageClass = { fg = M.colors.aqua },
  Typedef = { fg = M.colors.aqua },

  Identifier = { fg = M.colors.green },
  Function = { fg = M.colors.green },

  Statement = { fg = M.colors.pink },
  Operator = { fg = M.colors.pink },
  Label = { fg = M.colors.pink },
  Keyword = { fg = M.colors.pink },
  Conditional = { fg = M.colors.pink },
  Repeat = { fg = M.colors.pink },
  Exception = { fg = M.colors.pink },

  PreProc = { fg = M.colors.green },
  Include = { fg = M.colors.pink },
  Define = { fg = M.colors.pink },
  Macro = { fg = M.colors.green },
  PreCondit = { fg = M.colors.green },

  Special = { fg = M.colors.purple },
  SpecialChar = { fg = M.colors.pink },
  Delimiter = { fg = M.colors.pink },
  SpecialComment = { fg = M.colors.aqua },
  Tag = { fg = M.colors.pink },
  Debug = { fg = M.colors.red },

  Todo = { fg = M.colors.orange, bold = true, italic = true },
  Comment = { fg = M.colors.warmgrey, italic = true },

  Underlined = { fg = M.colors.green },
  Ignore = {},
  Error = { fg = M.colors.purered, bg = M.colors.lightblack3 },

  -- TreeSitter (matching vim decisions)
  ["@variable"] = { fg = M.colors.white },
  ["@variable.builtin"] = { fg = M.colors.purple },
  ["@variable.parameter"] = { fg = M.colors.orange },
  ["@variable.parameter.builtin"] = { fg = M.colors.orange },
  ["@variable.member"] = { fg = M.colors.white },

  ["@constant"] = { fg = M.colors.orange },
  ["@constant.builtin"] = { fg = M.colors.aqua },
  ["@constant.macro"] = { fg = M.colors.green },

  ["@module"] = { fg = M.colors.aqua },
  ["@label"] = { fg = M.colors.pink },

  ["@string"] = { fg = M.colors.yellow },
  ["@string.regexp"] = { fg = M.colors.yellow },
  ["@string.escape"] = { fg = M.colors.purple },
  ["@string.special"] = { fg = M.colors.pink },

  ["@character"] = { fg = M.colors.yellow },
  ["@character.special"] = { fg = M.colors.purple },

  ["@number"] = { fg = M.colors.purple },
  ["@boolean"] = { fg = M.colors.purple },
  ["@float"] = { fg = M.colors.purple },

  ["@function"] = { fg = M.colors.white },
  ["@function.builtin"] = { fg = M.colors.aqua },
  ["@function.call"] = { fg = M.colors.green },
  ["@function.macro"] = { fg = M.colors.green },

  ["@method"] = { fg = M.colors.green },
  ["@method.call"] = { fg = M.colors.green },

  ["@constructor"] = { fg = M.colors.aqua, italic = true },
  ["@parameter"] = { fg = M.colors.orange },

  ["@keyword"] = { fg = M.colors.pink },
  ["@keyword.function"] = { fg = M.colors.pink },
  ["@keyword.operator"] = { fg = M.colors.pink },
  ["@keyword.return"] = { fg = M.colors.pink },
  ["@keyword.import"] = { fg = M.colors.pink },

  ["@conditional"] = { fg = M.colors.pink },
  ["@repeat"] = { fg = M.colors.pink },
  ["@debug"] = { fg = M.colors.red },
  ["@exception"] = { fg = M.colors.pink },

  ["@type"] = { fg = M.colors.aqua, italic = true },
  ["@type.builtin"] = { fg = M.colors.aqua },
  ["@type.qualifier"] = { fg = M.colors.pink },
  ["@type.definition"] = { fg = M.colors.aqua },

  ["@storageclass"] = { fg = M.colors.aqua },
  ["@attribute"] = { fg = M.colors.purple },
  ["@attribute.builtin"] = { fg = M.colors.purple },
  ["@field"] = { fg = M.colors.white },
  ["@property"] = { fg = M.colors.green },

  ["@include"] = { fg = M.colors.pink },
  ["@preproc"] = { fg = M.colors.green },
  ["@define"] = { fg = M.colors.pink },
  ["@macro"] = { fg = M.colors.green },

  ["@operator"] = { fg = M.colors.pink },

  ["@punctuation.delimiter"] = { fg = M.colors.white },
  ["@punctuation.bracket"] = { fg = M.colors.white },
  ["@punctuation.special"] = { fg = M.colors.purple },

  ["@comment"] = { fg = M.colors.warmgrey, italic = true },
  ["@comment.documentation"] = { fg = M.colors.warmgrey, italic = true },

  ["@tag"] = { fg = M.colors.pink },
  ["@tag.builtin"] = { fg = M.colors.pink },
  ["@tag.attribute"] = { fg = M.colors.green },
  ["@tag.delimiter"] = { fg = M.colors.white },

  -- LSP Diagnostics (using colors from coc section)
  DiagnosticError = { fg = M.colors.purered },
  DiagnosticWarn = { fg = M.colors.orange },
  DiagnosticInfo = { fg = M.colors.aqua },
  DiagnosticHint = { fg = M.colors.aqua },
  DiagnosticUnderlineError = { undercurl = true, sp = M.colors.red },
  DiagnosticUnderlineWarn = { undercurl = true, sp = M.colors.orange },
  DiagnosticUnderlineInfo = { undercurl = true, sp = M.colors.orange },
  DiagnosticUnderlineHint = { undercurl = true, sp = M.colors.orange },

  -- Git
  GitSignsAdd = { fg = M.colors.green },
  GitSignsChange = { fg = M.colors.yellow },
  GitSignsDelete = { fg = M.colors.red },
}

M.setup = function()
  -- Clear existing highlights
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  -- Set colorscheme name
  vim.g.colors_name = "ultrakai"

  -- Apply highlights
  for group, options in pairs(M.highlights) do
    vim.api.nvim_set_hl(0, group, options)
  end
end

return M

-- Min Dark — port do tema VSCode (miguelsolorio.min-theme) para Neovim.
-- Cores extraídas de themes/min-dark.json. Ativa com `:colorscheme min-dark`.

vim.cmd.highlight("clear")
vim.o.background = "dark"
vim.g.colors_name = "min-dark"
vim.o.termguicolors = true

local c = {
  bg = "#1f1f1f",
  bg_alt = "#1a1a1a", -- sidebar / statusline / tabs
  bg_sel = "#212121",
  bg_hover = "#262626",
  bg_input = "#2a2a2a",
  line = "#303030", -- lineHighlightBorder
  guide = "#2a2a2a",
  guide_active = "#383838",
  fg = "#bbbbbb", -- punctuation / texto neutro
  fg_bright = "#f8f8f8", -- números, props
  fg_dim = "#888888",
  gray = "#727272", -- line numbers, tab inativa
  gray_dark = "#5c5c5c",
  gray_darker = "#444444",
  comment = "#6b737c",
  string = "#9db1c5",
  string_alt = "#ffab70", -- string.quoted, tags, links
  blue = "#79b8ff", -- constantes, variáveis, this
  purple = "#b392f0", -- funções, tipos
  red = "#f97583", -- keywords
  red_soft = "#ff7a84", -- bold/headings
  orange = "#ff9800", -- params, classes
  link = "#1976d2",
  err = "#cd3131",
  warn = "#cd9731",
  info = "#316bcd",
  diff_add = "#3a632a",
  diff_del = "#880638",
}

local hl = function(group, spec) vim.api.nvim_set_hl(0, group, spec) end

for group, spec in pairs({
  -- UI
  Normal = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.bg_alt },
  FloatBorder = { fg = c.gray_darker, bg = c.bg_alt },
  FloatTitle = { fg = "#fafafa", bg = c.bg_alt, bold = true },
  CursorLine = { bg = c.bg_sel },
  CursorLineNr = { fg = "#eaeaea" },
  LineNr = { fg = c.gray },
  SignColumn = { bg = c.bg },
  ColorColumn = { bg = c.guide },
  Visual = { bg = "#333333" },
  Search = { fg = c.bg, bg = c.string_alt },
  IncSearch = { fg = c.bg, bg = c.red_soft },
  CurSearch = { fg = c.bg, bg = c.red_soft },
  MatchParen = { fg = c.string_alt, bold = true },
  Cursor = { fg = c.bg, bg = "#fafafa" },
  Whitespace = { fg = c.guide },
  NonText = { fg = c.gray_darker },
  EndOfBuffer = { fg = c.bg },
  WinSeparator = { fg = c.bg, bg = c.bg },
  StatusLine = { fg = "#7e7e7e", bg = c.bg_alt },
  StatusLineNC = { fg = c.gray_darker, bg = c.bg_alt },
  TabLine = { fg = c.gray, bg = c.bg_alt },
  TabLineSel = { fg = "#fafafa", bg = c.bg },
  TabLineFill = { bg = c.bg_alt },
  -- O VSCode usa #1a1a1a no suggest widget, mas desenha borda nele. O pum do
  -- nvim não tem borda: com bg tão perto do editor (#1f1f1f) fica invisível.
  -- Sobe pro #2a2a2a (input.background do Min Dark) e destaca a seleção.
  Pmenu = { fg = "#d0d0d0", bg = c.bg_input },
  PmenuSel = { fg = "#f5f5f5", bg = "#3a3a3a" },
  PmenuKind = { fg = c.purple, bg = c.bg_input },
  PmenuKindSel = { fg = c.purple, bg = "#3a3a3a" },
  PmenuExtra = { fg = c.gray, bg = c.bg_input },
  PmenuExtraSel = { fg = c.fg, bg = "#3a3a3a" },
  PmenuMatch = { fg = c.string_alt, bg = c.bg_input, bold = true },
  PmenuMatchSel = { fg = c.string_alt, bg = "#3a3a3a", bold = true },
  PmenuSbar = { bg = c.bg_input },
  PmenuThumb = { bg = "#4a4a4a" },
  Folded = { fg = c.comment, bg = c.bg_sel },
  Title = { fg = c.red_soft, bold = true },
  Directory = { fg = c.blue },
  Question = { fg = c.blue },
  MoreMsg = { fg = c.blue },
  ModeMsg = { fg = c.fg_bright, bold = true },
  ErrorMsg = { fg = c.err },
  WarningMsg = { fg = c.warn },
  Conceal = { fg = c.gray },

  -- Sintaxe base
  Comment = { fg = c.comment, italic = true },
  Constant = { fg = c.blue },
  String = { fg = c.string_alt }, -- string.quoted = #ffab70 no VSCode (laranja)
  Character = { fg = c.string_alt },
  Number = { fg = c.fg_bright },
  Boolean = { fg = c.blue },
  Float = { fg = c.fg_bright },
  Identifier = { fg = c.fg },
  Function = { fg = c.purple },
  Statement = { fg = c.red },
  Conditional = { fg = c.red },
  Repeat = { fg = c.red },
  Label = { fg = c.red },
  Operator = { fg = c.fg },
  Keyword = { fg = c.red },
  Exception = { fg = c.red },
  PreProc = { fg = c.red },
  Include = { fg = c.red },
  Define = { fg = c.red },
  Macro = { fg = c.purple },
  Type = { fg = c.purple },
  StorageClass = { fg = c.red },
  Structure = { fg = c.purple },
  Typedef = { fg = c.purple },
  Special = { fg = c.string_alt },
  SpecialKey = { fg = c.gray_dark },
  Delimiter = { fg = c.fg },
  Underlined = { fg = c.string_alt, underline = true },
  Todo = { fg = c.bg, bg = c.warn, bold = true },
  Error = { fg = c.err },

  -- Treesitter
  ["@variable"] = { fg = c.fg },
  ["@variable.builtin"] = { fg = c.blue },
  ["@variable.parameter"] = { fg = c.orange },
  ["@variable.member"] = { fg = c.blue },
  ["@constant"] = { fg = c.blue },
  ["@constant.builtin"] = { fg = c.blue },
  ["@module"] = { fg = c.blue },
  ["@string"] = { fg = c.string_alt }, -- strings com aspas = laranja (VSCode)
  ["@string.documentation"] = { fg = c.comment }, -- docstring = cor de comentario
  ["@string.escape"] = { fg = c.string_alt },
  ["@string.regexp"] = { fg = c.string_alt },
  ["@string.special.url"] = { fg = c.string_alt, underline = true },
  ["@number"] = { fg = c.fg_bright },
  ["@function"] = { fg = c.purple },
  ["@function.builtin"] = { fg = c.purple },
  ["@function.call"] = { fg = c.purple },
  ["@function.method"] = { fg = c.purple },
  ["@constructor"] = { fg = c.purple },
  ["@keyword"] = { fg = c.red },
  ["@keyword.operator"] = { fg = c.red },
  ["@keyword.import"] = { fg = c.red },
  ["@type"] = { fg = c.purple },
  ["@type.builtin"] = { fg = c.purple },
  ["@attribute"] = { fg = c.fg_bright },
  ["@property"] = { fg = c.blue },
  ["@field"] = { fg = c.blue },
  ["@punctuation.bracket"] = { fg = c.fg },
  ["@punctuation.delimiter"] = { fg = c.fg },
  ["@punctuation.special"] = { fg = c.red },
  ["@tag"] = { fg = c.string_alt },
  ["@tag.attribute"] = { fg = c.fg_bright },
  ["@tag.delimiter"] = { fg = c.fg },
  ["@comment"] = { fg = c.comment, italic = true },
  ["@comment.todo"] = { fg = c.bg, bg = c.warn, bold = true },
  ["@comment.error"] = { fg = c.bg, bg = c.err, bold = true },
  ["@comment.warning"] = { fg = c.bg, bg = c.warn, bold = true },

  -- Markdown
  ["@markup.heading"] = { fg = c.red_soft, bold = true },
  ["@markup.heading.1"] = { fg = c.red_soft, bold = true },
  ["@markup.heading.2"] = { fg = c.string_alt, bold = true },
  ["@markup.heading.3"] = { fg = c.purple, bold = true },
  ["@markup.heading.4"] = { fg = c.blue, bold = true },
  ["@markup.heading.5"] = { fg = c.string, bold = true },
  ["@markup.heading.6"] = { fg = c.comment, bold = true },
  ["@markup.strong"] = { fg = c.red_soft, bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.link"] = { fg = c.string_alt },
  ["@markup.link.url"] = { fg = c.link, underline = true },
  ["@markup.link.label"] = { fg = c.blue },
  ["@markup.list"] = { fg = c.red_soft },
  ["@markup.raw"] = { fg = c.string },
  ["@markup.quote"] = { fg = c.comment, italic = true },

  -- LSP semantic tokens
  ["@lsp.type.class"] = { fg = c.orange },
  ["@lsp.type.enum"] = { fg = c.orange },
  ["@lsp.type.interface"] = { fg = c.blue },
  ["@lsp.type.method"] = { fg = c.purple },
  ["@lsp.type.function"] = { fg = c.purple },
  ["@lsp.type.parameter"] = { fg = c.orange },
  ["@lsp.type.property"] = { fg = c.blue },
  ["@lsp.type.variable"] = { fg = c.blue },
  ["@lsp.type.enumMember"] = { fg = c.blue },
  ["@lsp.type.namespace"] = { fg = c.blue },
  ["@lsp.type.type"] = { fg = c.purple },
  ["@lsp.type.keyword"] = { fg = c.red },
  ["@lsp.type.comment"] = {},

  -- Diagnostics
  DiagnosticError = { fg = c.err },
  DiagnosticWarn = { fg = c.warn },
  DiagnosticInfo = { fg = c.info },
  DiagnosticHint = { fg = c.gray_dark },
  DiagnosticUnnecessary = { fg = "#5f6b78" }, -- fade legível tipo opacity 0.5 do VSCode
  DiagnosticUnderlineError = { undercurl = true, sp = c.err },
  DiagnosticUnderlineWarn = { undercurl = true, sp = c.warn },
  DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
  DiagnosticUnderlineHint = { undercurl = true, sp = c.gray_dark },

  -- Diff / git
  DiffAdd = { bg = c.diff_add },
  DiffDelete = { bg = c.diff_del },
  DiffChange = { bg = "#2a2a2a" },
  DiffText = { bg = "#3a3a3a" },
  Added = { fg = "#7cb87c" },
  Removed = { fg = c.red_soft },
  Changed = { fg = c.string_alt },
  GitSignsAdd = { fg = "#7cb87c" },
  GitSignsChange = { fg = c.string_alt },
  GitSignsDelete = { fg = c.red_soft },

  -- Plugins (LazyVim padrão)
  NeoTreeNormal = { fg = "#9e9e9e", bg = c.bg_alt },
  NeoTreeNormalNC = { fg = "#9e9e9e", bg = c.bg_alt },
  NeoTreeGitIgnored = { fg = c.gray_darker },
  -- Estilo VSCode: texto de pasta = mesma cor neutra do arquivo, SEM bold,
  -- desacoplado da cor do icone. So o icone/git status colore.
  NeoTreeDirectoryName = { fg = c.fg },
  NeoTreeDirectoryIcon = { fg = c.fg_dim }, -- icone de pasta sutil (Min = mono)
  NeoTreeFileName = { fg = c.fg },
  NeoTreeFileNameOpened = { fg = c.fg },
  NeoTreeFileIcon = {}, -- deixa termicons/devicons colorir o icone do arquivo
  NeoTreeRootName = { fg = c.fg_bright, bold = true }, -- header do projeto (VSCode)
  NeoTreeIndentMarker = { fg = c.guide }, -- guias de indent sutis
  NeoTreeExpander = { fg = c.gray }, -- chevron › ⌄
  NeoTreeCursorLine = { bg = c.bg_sel },
  NeoTreeDimText = { fg = c.gray_dark },
  NeoTreeMessage = { fg = c.gray_dark, italic = true },
  NeoTreeModified = { fg = c.string_alt }, -- dot ● de nao-salvo
  NeoTreeTitleBar = { fg = c.fg_bright, bg = c.bg_alt },
  -- Git status colorindo o TEXTO (use_git_status_colors), cores do VSCode
  NeoTreeGitModified = { fg = c.string_alt },
  NeoTreeGitAdded = { fg = "#7cb87c" },
  NeoTreeGitUntracked = { fg = "#7cb87c" },
  NeoTreeGitDeleted = { fg = c.red_soft },
  NeoTreeGitConflict = { fg = c.orange },
  NeoTreeGitStaged = { fg = "#7cb87c" },
  NeoTreeGitUnstaged = { fg = c.string_alt },
  TelescopeNormal = { fg = c.fg, bg = c.bg_alt },
  TelescopeBorder = { fg = c.gray_darker, bg = c.bg_alt },
  TelescopeSelection = { fg = "#f5f5f5", bg = c.bg_sel },
  TelescopeMatching = { fg = c.string_alt, bold = true },
  TelescopePromptTitle = { fg = "#fafafa", bg = c.bg_alt },
  IndentBlanklineChar = { fg = c.guide },
  SnacksIndent = { fg = c.guide },
  SnacksIndentScope = { fg = c.guide_active },
  IblIndent = { fg = c.guide },
  IblScope = { fg = c.guide_active },
  SnacksPickerTree = { fg = c.guide }, -- guias do explorer sutis, estilo VSCode
  WhichKeyFloat = { bg = c.bg_alt },
  BlinkCmpMenu = { fg = "#d0d0d0", bg = c.bg_input },
  BlinkCmpMenuBorder = { fg = c.gray_darker, bg = c.bg_input },
  BlinkCmpMenuSelection = { fg = "#f5f5f5", bg = "#3a3a3a" },
  BlinkCmpLabelMatch = { fg = c.string_alt, bold = true },
  BlinkCmpKind = { fg = c.purple },
  BlinkCmpDoc = { fg = c.fg, bg = c.bg_alt },
  BlinkCmpDocBorder = { fg = c.gray_darker, bg = c.bg_alt },
  LspInlayHint = { fg = c.gray_darker, bg = c.bg_sel },

  -- Bufferline (tabs) — bufferline auto-deriva e escurece demais (#111).
  -- Forca as cores de tab do Min Dark: barra #1a1a1a, tab ativa #1f1f1f.
  BufferLineFill = { fg = c.gray, bg = c.bg_alt }, -- editorGroupHeader.tabsBackground
  BufferLineBackground = { fg = c.gray, bg = c.bg_alt }, -- tab inativa
  BufferLineBufferVisible = { fg = c.gray, bg = c.bg_alt },
  BufferLineBufferSelected = { fg = "#fafafa", bg = c.bg, bold = true }, -- tab ativa
  BufferLineTab = { fg = c.gray, bg = c.bg_alt },
  BufferLineTabSelected = { fg = "#fafafa", bg = c.bg },
  BufferLineTabSeparator = { fg = c.bg_alt, bg = c.bg_alt },
  BufferLineTabSeparatorSelected = { fg = c.bg_alt, bg = c.bg },
  BufferLineTabClose = { fg = c.gray, bg = c.bg_alt },
  BufferLineCloseButton = { fg = c.gray, bg = c.bg_alt },
  BufferLineCloseButtonVisible = { fg = c.gray, bg = c.bg_alt },
  BufferLineCloseButtonSelected = { fg = c.gray, bg = c.bg },
  BufferLineModified = { fg = c.string_alt, bg = c.bg_alt },
  BufferLineModifiedVisible = { fg = c.string_alt, bg = c.bg_alt },
  BufferLineModifiedSelected = { fg = c.string_alt, bg = c.bg },
  BufferLineSeparator = { fg = c.bg_alt, bg = c.bg_alt },
  BufferLineSeparatorVisible = { fg = c.bg_alt, bg = c.bg_alt },
  BufferLineSeparatorSelected = { fg = c.bg_alt, bg = c.bg },
  -- Barra de acento a esquerda da tab ativa (tab.activeBorderTop do VSCode)
  BufferLineIndicatorSelected = { fg = c.blue, bg = c.bg },
  BufferLineIndicatorVisible = { fg = c.bg_alt, bg = c.bg_alt },
  BufferLineDuplicate = { fg = c.gray_dark, bg = c.bg_alt },
  BufferLineDuplicateVisible = { fg = c.gray_dark, bg = c.bg_alt },
  BufferLineDuplicateSelected = { fg = c.gray_dark, bg = c.bg },
  BufferLineOffsetSeparator = { fg = c.bg_alt, bg = c.bg_alt }, -- separador do neo-tree
}) do
  hl(group, spec)
end

-- Terminal (ANSI) alinhado ao Min Dark
vim.g.terminal_color_0 = c.bg_alt
vim.g.terminal_color_1 = c.red
vim.g.terminal_color_2 = "#7cb87c"
vim.g.terminal_color_3 = c.string_alt
vim.g.terminal_color_4 = c.blue
vim.g.terminal_color_5 = c.purple
vim.g.terminal_color_6 = c.string
vim.g.terminal_color_7 = c.fg
vim.g.terminal_color_8 = c.gray_dark
vim.g.terminal_color_9 = c.red_soft
vim.g.terminal_color_10 = "#8fd18f"
vim.g.terminal_color_11 = c.orange
vim.g.terminal_color_12 = c.blue
vim.g.terminal_color_13 = c.purple
vim.g.terminal_color_14 = c.string
vim.g.terminal_color_15 = c.fg_bright

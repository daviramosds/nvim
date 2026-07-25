-- Indent guides no codigo (VSCode). snacks ja tem, so ligar.
-- Char "\u{258F}" (▏ LEFT ONE EIGHTH BLOCK) = traco fininho igual VSCode.
-- Escape unicode em vez do glyph literal pra nao corromper na escrita.
local thin = "\u{258F}"
return {
  "folke/snacks.nvim",
  opts = {
    indent = {
      enabled = true,
      animate = { enabled = false },
      indent = { char = thin },
      scope = { char = thin },
    },
  },
}

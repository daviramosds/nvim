-- Diagnostics no estilo VSCode: sem texto inline, só fade + underline + hover.
return {
  "neovim/nvim-lspconfig",
  opts = {
    diagnostics = {
      virtual_text = false, -- some "Symbol '$stripe' is declared but not used" na linha
      underline = true,     -- squiggle embaixo do símbolo
      update_in_insert = false,
    },
  },
}

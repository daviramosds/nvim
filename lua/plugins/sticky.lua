-- Sticky scroll: cabecalho da funcao cola no topo ao rolar (VSCode sticky scroll)
return {
  "nvim-treesitter/nvim-treesitter-context",
  event = "LazyFile",
  opts = { max_lines = 3, multiline_threshold = 1 },
}

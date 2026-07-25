-- Tabs estilo VSCode: retas, sem slant
return {
  "akinsho/bufferline.nvim",
  opts = {
    options = {
      separator_style = "thin",
      always_show_bufferline = true,
      show_buffer_close_icons = true,
      -- Remove o titulo "Neo-tree" do topo da sidebar (VSCode nao tem)
      offsets = {
        {
          filetype = "neo-tree",
          text = "",
          highlight = "BufferLineFill", -- neutro #1a1a1a (era "Directory" = azul)
          text_align = "left",
        },
        { filetype = "snacks_layout_box" },
      },
    },
  },
}

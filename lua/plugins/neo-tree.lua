-- Neo-tree estilo VSCode. O switch `vim.g.lazyvim_explorer = "neo-tree"`
-- (em config/options.lua) ja importa o extra e faz <leader>e abrir aqui.
-- Este arquivo so ajusta o VISUAL/comportamento pra bater com o explorer do VSCode.
-- === Cores de pasta por nome, estilo VSCode (material-icon-theme) ===
-- So COR (guifg) — o glyph continua o default do neo-tree.
local dir_colors = {
  default = "#7aa2f7", -- azul (pasta padrao)
  git     = "#f7768e", -- .git/.github (rosa/vermelho)
  node    = "#9ece6a", -- node_modules (verde)
  src     = "#7dcfff", -- src/lib/app (ciano)
  test    = "#73daca", -- test/spec (teal)
  docs    = "#7dcfff", -- docs (ciano)
  config  = "#e0af68", -- config/.config (amarelo)
  dist    = "#565f89", -- dist/build/target (apagado)
  assets  = "#bb9af7", -- public/assets/img (roxo)
}

local dir_map = {
  [".git"] = "git", [".github"] = "git", [".gitlab"] = "git",
  node_modules = "node",
  src = "src", lib = "src", app = "src", source = "src", lua = "src",
  test = "test", tests = "test", spec = "test", __tests__ = "test",
  doc = "docs", docs = "docs",
  config = "config", [".config"] = "config", conf = "config", nvim = "config",
  dist = "dist", build = "dist", out = "dist", target = "dist", node = "dist",
  public = "assets", assets = "assets", static = "assets", img = "assets", images = "assets",
}

local function dir_hl(name)
  return "NeoTreeDirIcon_" .. (dir_map[name:lower()] or "default")
end

local function set_dir_hls()
  for k, c in pairs(dir_colors) do
    vim.api.nvim_set_hl(0, "NeoTreeDirIcon_" .. k, { fg = c })
  end
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_dir_hls })
set_dir_hls()

return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    close_if_last_window = true,
    popup_border_style = "rounded",
    enable_git_status = true,
    enable_diagnostics = true,
    -- VSCode nao tem abas de "source" (filesystem/buffers/git) no topo da sidebar
    source_selector = { winbar = false, statusline = false },
    default_component_configs = {
      container = {
        enable_character_fade = true, -- default: fade no fim de nomes longos
        right_padding = 1, -- respiro entre badge git e a borda direita (VSCode)
      },
      indent = {
        indent_size = 2,
        padding = 1,
        with_markers = true,
        indent_marker = "\u{258F}", -- ▏ traco fininho (igual snacks/VSCode)
        last_indent_marker = "\u{258F}",
        highlight = "NeoTreeIndentMarker",
        with_expanders = true,
        expander_collapsed = "\u{F460}", -- chevron p/ direita = fechado (VSCode)
        expander_expanded = "\u{F47C}", -- chevron p/ baixo = aberto (VSCode)
        expander_highlight = "NeoTreeExpander",
      },
      -- Sem override de icone: usa os glyphs default do neo-tree pra pasta
      -- (   󰉖) e devicons/termicons pros arquivos. NAO redefinir aqui:
      -- glyphs nerd-font se perdem na escrita e viram "" (= pasta sem icone).
      modified = { symbol = "●" }, -- dot de nao-salvo (VSCode)
      -- Recolore o icone da pasta por nome (VSCode material). NAO mexe no
      -- glyph (evita corrupcao nerd-font). Arquivos seguem devicons/termicons.
      icon = {
        provider = function(icon, node, state)
          if node.type == "directory" then
            icon.highlight = dir_hl(node.name)
          elseif node.type == "file" or node.type == "terminal" then
            local ok, dev = pcall(require, "nvim-web-devicons")
            if ok then
              local nm = node.type == "terminal" and "terminal" or node.name
              local devicon, hl = dev.get_icon(nm)
              icon.text = devicon or icon.text
              icon.highlight = hl or icon.highlight
            end
          end
          return icon
        end,
      },
      name = {
        trailing_slash = false,
        use_git_status_colors = true, -- git colore o TEXTO do arquivo (VSCode)
        highlight = "NeoTreeFileName",
      },
      git_status = {
        symbols = {
          -- Letras estilo VSCode (M/U/A/D/R/C). A cor (highlight) ja diferencia
          -- staged vs unstaged, entao staged/unstaged/ignored ficam sem glyph.
          added = "A",
          modified = "M",
          deleted = "D",
          renamed = "R",
          untracked = "U",
          ignored = "", -- VSCode nao poe badge, so escurece o texto
          unstaged = "",
          staged = "",
          conflict = "C",
        },
      },
    },
    window = {
      position = "left", -- sidebar a esquerda (VSCode)
      width = 34,
      mappings = {
        ["<space>"] = "none", -- libera space como leader dentro do tree
        ["l"] = "open",
        ["h"] = "close_node",
        ["<cr>"] = "open",
        ["<2-LeftMouse>"] = "open", -- duplo clique abre (VSCode)
      },
    },
    filesystem = {
      bind_to_cwd = false,
      follow_current_file = { enabled = true, leave_dirs_open = true },
      use_libuv_file_watcher = true,
      hijack_netrw_behavior = "open_default", -- abrir uma pasta abre o neo-tree
      filtered_items = {
        visible = true, -- VSCode mostra dotfiles/gitignored (so escurece)
        hide_dotfiles = false,
        hide_gitignored = false,
        hide_hidden = false,
      },
    },
  },
}

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Múltiplos terminais independentes via Snacks (toggle por id).
-- <C-1>..<C-3> funcionam no kitty (protocolo de teclado); <leader>t1.. é reserva
-- caso abra em terminal sem esse suporte.
for i = 1, 3 do
  local toggle = function()
    Snacks.terminal(nil, { id = i })
  end
  vim.keymap.set({ "n", "t" }, "<C-" .. i .. ">", toggle, { desc = "Toggle Terminal " .. i })
  vim.keymap.set({ "n", "t" }, "<leader>t" .. i, toggle, { desc = "Toggle Terminal " .. i })
end

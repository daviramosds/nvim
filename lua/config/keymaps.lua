-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Múltiplos terminais independentes via Snacks (toggle por id).
-- <C-1>..<C-9> funcionam no kitty (protocolo de teclado); <leader>t1.. é reserva
-- caso abra em terminal sem esse suporte.
for i = 1, 9 do
  local toggle = function()
    Snacks.terminal(nil, { id = i })
  end
  vim.keymap.set({ "n", "t" }, "<C-" .. i .. ">", toggle, { desc = "Toggle Terminal " .. i })
  vim.keymap.set({ "n", "t" }, "<leader>t" .. i, toggle, { desc = "Toggle Terminal " .. i })
end

-- jk = volta pro normal mode em todos os modos que dao pra "sair".
-- Nao mapeia normal mode (quebraria o movimento j/k). Terminal usa <C-\><C-n>.
vim.keymap.set({ "i", "v", "s" }, "jk", "<Esc>", { desc = "Voltar pro normal mode" })
vim.keymap.set("c", "jk", "<C-c>", { desc = "Voltar pro normal mode" })
vim.keymap.set("t", "jk", "<C-\\><C-n>", { desc = "Voltar pro normal mode" })

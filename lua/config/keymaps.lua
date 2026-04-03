-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here


local map = vim.keymap.set

for i = 1, 9 do
  map("n", "<leader>b" .. i, function()
    require("bufferline").go_to(i, true)
  end, { desc = "Go to buffer " .. i })
end

map("n", "<leader>b0", "<Cmd>BufferLineGoToBuffer -1<CR>", { desc = "Go to last buffer" })

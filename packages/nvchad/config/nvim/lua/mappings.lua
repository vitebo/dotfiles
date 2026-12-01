require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- dotfiles: Ghostty (packages/ghostty) sends shift+enter as alt+enter (ESC + CR),
-- which would leave insert mode: keep it a plain enter.
map("i", "<M-CR>", "<CR>", { desc = "dotfiles: shift+enter is enter" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

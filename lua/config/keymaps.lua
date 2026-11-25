-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open dashboard when pressing <leader>h.
vim.keymap.set("n", "<leader>h", function()
	Snacks.dashboard.open()
end, { desc = "Open Dashboard" })

vim.keymap.set("i", "<C-H>", "<C-W>")

vim.keymap.set("i", "<C-e>", "<C-e>", { noremap = true })
vim.keymap.set("i", "<C-z>", "<C-y>")

vim.keymap.set("n", "<C-a>", function()
	vim.cmd("normal! ggVG")
	end
)

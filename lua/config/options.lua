-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Show tabs and spaces
vim.opt.list = true
vim.opt.listchars = {
	tab = "→ ",
	trail = "·",
	space = "·",
}

-- Use tabs instead of spaces
vim.opt.expandtab = false

-- Prevent reformatting on save
vim.g.autoformat = false

-- Set shell
if vim.fn.executable("/usr/bin/zsh") == 1 then
	vim.opt.shell = "/usr/bin/zsh"
elseif vim.fn.executable("pwsh") == 1 then
	vim.opt.shell = "pwsh" -- Use "pwsh" for PowerShell 7+
elseif vim.fn.executable("powershell") == 1 then
	vim.opt.shell = "powershell" -- Use "powershell" for Windows PowerShell 5.1
end

-- Other options
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.spell = true

-- Remap arrow keys in Insert mode for screen line/character navigation
vim.api.nvim_set_keymap("i", "<Up>", "<C-o>gk", {})
vim.api.nvim_set_keymap("i", "<Down>", "<C-o>gj", {})

-- Wrap with arrow keys
vim.opt.whichwrap:append("<,>,[,]")

-- Copilot
if vim.fn.has("win32") == 1 then
  vim.g.copilot_node_command = "node"
end

-- Remove syntax highlighting performance cap
vim.opt.synmaxcol = 0

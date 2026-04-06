-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

require("lspconfig").clangd.setup({
	cmd = { "C:/msys64/clang64/bin/clangd.exe" },
})

vim.api.nvim_set_hl(0, "Normal",      { bg = "#161124" })
vim.api.nvim_set_hl(0, "SignColumn",  { bg = "#291b40" })
vim.api.nvim_set_hl(0, "LineNr",      { bg = "#1d172b" })
vim.api.nvim_set_hl(0, "NormalNC",    { bg = "#15101f" })
vim.api.nvim_set_hl(0, "CursorLine",  { bg = "#3d325d" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#241d32" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "#241d32" })

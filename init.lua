-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.cmd("Copilot disable")

vim.opt.clipboard = "unnamedplus"

-- clangd
if vim.fn.filereadable("C:/msys64/clang64/bin/clangd.exe") == 1 then
	Clangd = "C:/msys64/clang64/bin/clangd.exe"
elseif vim.fn.filereadable("/usr/bin/clangd") == 1 then
	Clangd = "/usr/bin/clangd"
end
require("lspconfig").clangd.setup({
  cmd = {
		Clangd,
  },
})

-- color
require("trouble").setup({
  win = {
    wo = {
      winhighlight = "Normal:TroubleBg,NormalNC:TroubleBg,EndOfBuffer:TroubleBg",
    },
  },
})
vim.opt.termguicolors = true
vim.api.nvim_set_hl(0, "Normal",      { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn",  { bg = "none" })
vim.api.nvim_set_hl(0, "LineNr",      { bg = "none", fg = "#cc88aa" })
vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "#cc88aa" })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "#cc88aa" })
vim.api.nvim_set_hl(0, "NormalNC",    { bg = "none" })
vim.api.nvim_set_hl(0, "CursorLine",  { bg = "#3d325d" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, "TroubleBg",   { bg = "none" })

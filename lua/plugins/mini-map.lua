return {
  "nvim-mini/mini.map",
  version = false,
  config = function()
    local map = require("mini.map")

    map.setup({
      integrations = {
        map.gen_integration.builtin_search(),
        map.gen_integration.diagnostic(),
        map.gen_integration.gitsigns(), -- requires gitsigns.nvim
      },
      symbols = {
        encode = map.gen_encode_symbols.dot("4x2"),
      },
      window = {
        focusable = false,
        side = "right",
        show_integration_count = false,
        width = 10,
        winblend = 25,
      },
    })

	vim.keymap.set("n", "<Leader>mm", MiniMap.toggle, { desc = "Toggle Mini Map" })
	vim.keymap.set("n", "<Leader>mf", MiniMap.toggle_focus, { desc = "Focus Mini Map" })
	vim.keymap.set("n", "<Leader>mr", MiniMap.refresh, { desc = "Refresh Mini Map" })

  end,
}

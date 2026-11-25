return {
	{
		"folke/tokyonight.nvim",
		opts = {
			on_highlights = function(hl, c)
				hl.DiagnosticUnnecessary = { fg = "none" }
			end,
		},
	},
}

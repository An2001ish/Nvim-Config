return {
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		-- config = function()
		-- 	require("noice").setup({
		-- 		cmdline = {
		-- 			enabled = false,
		-- 		},
		-- 	})
		-- end,
		opts = {
			lsp = {
				-- Improve hover documentation
				hover = {
					enabled = true,
				},

				-- Improve signature help
				signature = {
					enabled = true,
				},

				message = {
					enabled = true,
				},
			},

			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				inc_rename = true,
				lsp_doc_border = true,
			},
		},
	},
}

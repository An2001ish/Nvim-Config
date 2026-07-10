return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		config = function()
			local conform = require("conform")

			conform.setup({
				formatters_by_ft = {
					javascript = { "prettier" },
					typescript = { "prettier" },
					javascriptreact = { "prettier" },
					typescriptreact = { "prettier" },
					css = { "prettier" },
					html = { "prettier" },
					json = { "prettier" },
					markdown = { "prettier" },
					python = { "ruff_format", "ruff_organize_imports" },
					lua = { "stylua" },
				},

				javascript = { "prettier" },

				format_on_save = {
					timeout_ms = 500,
				},
			})

			--format on space_f

			vim.keymap.set({ "n", "v" }, "<leader>f", function()
				conform.format({
					lsp_fallback = true,
					async = false,
					timeout_ms = 1000,
				})
			end, { desc = "Format code" })
		end,
	},

	-- Auto close tags
	{
		"windwp/nvim-ts-autotag",
		ft = {
			"html",
			"css",
			"javascript",
			"typescript",
			"javascriptreact",
			"typescriptreact",
			"python",
		},
		opts = {},
	},
}

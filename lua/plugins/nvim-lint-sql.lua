return {
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lint = require("lint")

			-- Use sqlfluff for SQL files
			lint.linters_by_ft = {
				sql = { "sqlfluff" },
			}

			-- Run linting automatically
			vim.api.nvim_create_autocmd({
				"BufEnter",
				"BufWritePost",
				"InsertLeave",
			}, {
				callback = function()
					lint.try_lint()
				end,
			})

			-- Optional manual keymap
			vim.keymap.set("n", "<leader>l", function()
				lint.try_lint()
			end, { desc = "Run linter" })
		end,
	},
}

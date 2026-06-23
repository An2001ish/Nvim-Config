return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },

	config = function()
		require("telescope").setup({
			defaults = {
				file_ignore_patterns = {
					"node_modules",
					".git/",
					"dist/",
					"build/",
					".next/",
					"coverage/",
					".venv/",
					"__pycache__/",
				},
			},

			pickers = {
				find_files = {
					hidden = true,
					no_ignore = true,
				},
			},
		})

		local builtin = require("telescope.builtin")

		vim.keymap.set("n", "<leader>ff", function()
			builtin.find_files()
		end, { desc = "Find files (cwd)" })

		-- vim.keymap.set("n", "<leader>fd", function()
		--   builtin.find_files({ cwd = vim.loop.cwd() })
		-- end, { desc = "Find files (project root)" })

		vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
	end,
}

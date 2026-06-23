return {
	"nvim-treesitter/nvim-treesitter-context",
	event = "BufReadPre",

	config = function()
		local ok, ts_context = pcall(require, "treesitter-context")
		if not ok then
			return
		end

		ts_context.setup({
			enable = true,

			-- how many lines of context to show
			max_lines = 3,

			-- trim scope name if too long
			trim_scope = "outer",

			-- patterns where context should appear
			patterns = {
				default = {
					"class",
					"function",
					"method",
					"for",
					"while",
					"if",
					"switch",
					"case",
				},

				-- HTML / JSX support (VERY useful for you)
				html = {
					"element",
					"fragment",
					"script_element",
				},

				javascript = {
					"function",
					"arrow_function",
					"class",
				},

				typescript = {
					"function",
					"method",
					"class",
					"interface",
				},
			},

			-- show separator line
			separator = nil,

			-- keep context on top even when scrolling fast
			mode = "cursor",

			-- disable on very large files (performance safety)
			zindex = 20,
		})

		-- optional keymap to toggle it
		vim.keymap.set("n", "<leader>tc", function()
			ts_context.toggle()
		end, { desc = "Toggle Treesitter Context" })

		vim.api.nvim_set_hl(0, "TreesitterContextBottom", {
			underline = true,
			sp = "#FFFFFF",
		})
	end,
}

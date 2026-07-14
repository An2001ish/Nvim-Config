return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",

	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local ok, ts = pcall(require, "nvim-treesitter.configs")
		if not ok then
			return
		end

		ts.setup({
			ensure_installed = {
				"javascript",
				"typescript",
				"lua",
				"html",
				"css",
				"tsx",
				"jsx",
				"python",
				"cpp",
				"sql",
				"jinja",
			},

			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
			autotag = {
				enable = true,
			},
		})
	end,
}

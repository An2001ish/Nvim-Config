return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		indent = {
			char = "▏", -- static indent lines like VS Code
		},

		scope = {
			enabled = false, -- IMPORTANT: disable scope here (we use mini.indentscope instead)
		},
	},
}

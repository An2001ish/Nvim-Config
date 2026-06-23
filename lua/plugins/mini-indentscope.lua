return {
	"echasnovski/mini.indentscope",
	version = false, -- use latest
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		require("mini.indentscope").setup({
			symbol = "│", -- you can change to "▏" or "▎"
			options = {
				try_as_border = true,
			},
			draw = {
				delay = 0,

				animation = require("mini.indentscope").gen_animation.linear({
					duration = 300,
					unit = "total",
				}),
			},
		})
	end,
}

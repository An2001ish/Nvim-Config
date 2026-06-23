return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			background = {
				dark = "mocha",
			},
			transparent_background = true,
			custom_highlights = { --line number colors
				linenrabove = { fg = "#c0c0c0" },
				linenrbelow = { fg = "#c0c0c0" },
			},
			color_overrides = {
				mocha = {
					base = "#1e1e2e", -- editor background (if not transparent)
					mantle = "#181825",
					crust = "#11111b",

					text = "#f5f5f5", -- default text
					subtext0 = "#0566b2",
					subtext1 = "#d0d0d0",

					surface0 = "#4d4d4d",
					surface1 = "#3a3a3a",
					surface2 = "#4a4a4a",

					blue = "#72d5ff",
					lavender = "#a1adfe",
					sapphire = "#43b3e5",
					sky = "#5dcfe4",

					green = "#92dd8c",
					yellow = "#f4c766",
					peach = "#f99e66",
					red = "#f17497",
					maroon = "#e68796",
					pink = "#fbe5f5",
					--mauve = "#b883f4",
				},
			},
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}

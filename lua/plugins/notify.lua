return {
	"rcarriga/nvim-notify",
	config = function()
		local notify = require("notify")

		notify.setup({
			stages = "fade_in_slide_out",
			timeout = 3000,
			render = "default",
			background_colour = "#000000",
			max_width = 80,
			max_height = 20,
		})

		vim.notify = notify
	end,
}

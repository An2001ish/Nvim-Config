return {
	"akinsho/bufferline.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	version = "*",
	opts = {
		options = {
			mode = "buffers",
			indicator = { style = "underline" },
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(count, level, diagnostics_dict, context)
				local s = ""

				for e, n in pairs(diagnostics_dict) do
					local icon = e == "error" and " " or (e == "warning" and " ") or " "

					s = s .. icon .. n .. " "
				end

				return s
			end,
		},
	},
}

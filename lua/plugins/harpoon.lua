return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	config = function()
		local harpoon = require("harpoon")

		harpoon:setup()

		vim.keymap.set("n", "<leader>a", function()
			harpoon:list():add()
			vim.notify("Harpooned")
		end, { desc = "Add file to Harpoon" })

		vim.keymap.set("n", "<leader>hd", function()
			harpoon:list():remove()
			vim.notify("unHarpooned")
		end, { desc = "Remove file from Harpoon" })

		vim.keymap.set("n", "<leader>hc", function()
			harpoon:list():clear()
			vim.notify("Harpoon Cleared!")
		end, { desc = "Clear Harpoon List" })

		vim.keymap.set("n", "<leader>h", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon Menu" })

		vim.keymap.set("n", "<M-q>", function()
			harpoon:list():select(1)
		end, { desc = "Harpoon File 1" })

		vim.keymap.set("n", "<M-w>", function()
			harpoon:list():select(2)
		end, { desc = "Harpoon File 2" })

		vim.keymap.set("n", "<M-e>", function()
			harpoon:list():select(3)
		end, { desc = "Harpoon File 3" })

		vim.keymap.set("n", "<M-r>", function()
			harpoon:list():select(4)
		end, { desc = "Harpoon File 4" })

		vim.keymap.set("n", "<leader>hn", function()
			harpoon:list():next()
		end, { desc = "Next Harpoon File" })

		vim.keymap.set("n", "<leader>hp", function()
			harpoon:list():prev()
		end, { desc = "Previous Harpoon File" })

		--remove harpoon
	end,
}

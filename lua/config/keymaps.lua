-- Map leader w to Save
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })

-- Map leader q to Quit
vim.keymap.set("n", "<leader>qq", ":q<CR>", { desc = "Quit window" })

-- Map leader wq to write and quit
vim.keymap.set("n", "<leader>wq", ":wq<CR>", { desc = "write and quit window" })

--tree
vim.keymap.set("n", "<leader>ee", ":NvimTreeToggle<CR>")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
-- easier window navigation
-- vim.keymap.set("n", "<C-h>", "<C-w>h")
-- vim.keymap.set("n", "<C-l>", "<C-w>l")
-- vim.keymap.set("n", "<C-j>", "<C-w>j")
-- vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<M-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<M-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<M-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<M-k>", "<C-w>k", { desc = "Move to upper window" })

-- Navigate between buffers
vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { silent = true })
vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { silent = true })

--Delete current buffer
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete!<CR>", {
	silent = true,
	desc = "Delete current buffer",
})

--terminal
local terminal = require("config.terminal")
vim.keymap.set("n", "<leader>t", terminal.toggle)

--retain yanked register
vim.keymap.set("x", "<leader>p", [["_dP]])

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

--select and move
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

--halfpage jump without moving cursor
vim.keymap.set("n", "<M-d>", "<C-d>zz")
vim.keymap.set("n", "<M-u>", "<C-u>zz")
vim.keymap.set("n", "<M-f>", "<C-f>zz")

--clear telescope marks
vim.keymap.set("n", "<leader>dm", function()
	vim.cmd("delmarks a-z")
	vim.cmd("delmarks A-Z")
	vim.notify("Marks cleared")
end, { desc = "Clear marks" })

--select full and yank screen content
vim.keymap.set("n", "<leader>yy", "ggVGy", { desc = "Yank entire buffer" })

--select full screen content
vim.keymap.set("n", "<leader>mm", "ggVG", { desc = "Select entire buffer" })

--organize imports
vim.keymap.set("n", "<leader>oi", function()
	vim.lsp.buf.code_action({
		context = {
			only = { "source.organizeImports" },
			diagnostics = {},
		},
		apply = true,
	})
end, { desc = "Organize Imports" })

--generate doc
vim.keymap.set("n", "<leader>gd", function()
	require("neogen").generate()
end, { desc = "Generate documentation" })

--goto defination
vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
	desc = "Go to Definition",
})

--Dadbod
vim.keymap.set("n", "<leader>du", "<cmd>DBUIToggle<CR>", {
	desc = "Toggle Dadbod UI",
})

vim.keymap.set("n", "<leader>df", "<cmd>DBUIFindBuffer<CR>", {
	desc = "Find DB Buffer",
})

vim.keymap.set("n", "<leader>da", "<cmd>DBUIAddConnection<CR>", {
	desc = "Add DB Connection",
})

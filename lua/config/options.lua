vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.undofile = true
local undodir = vim.fn.stdpath("state") .. "/undo//"

if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end
vim.opt.undodir = undodir

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true

vim.opt.clipboard = "unnamedplus"

vim.opt.cursorline = true

vim.opt.signcolumn = "yes"

--for bufferline
vim.opt.hidden = true

-- inline error messages
vim.diagnostic.config({
	virtual_text = {
		prefix = "●",
		severity = {
			min = vim.diagnostic.severity.ERROR,
		},
	},
	signs = true,
	underline = true,
	update_in_insert = false,
})

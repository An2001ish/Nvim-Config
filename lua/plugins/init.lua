return {
	-- LSP config
	{
		"neovim/nvim-lspconfig", --this was only there
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
			})

			vim.lsp.config("ts_ls", {
				capabilities = capabilities,
			})

			vim.lsp.config("pyright", {
				capabilities = capabilities,
				filetypes = { "python" },
			})

			vim.lsp.config("ruff", {
				capabilities = capabilities,
			})

			vim.lsp.config("tailwindcss", {
				capabilities = capabilities,
				filetypes = {
					"html",
					"javascriptreact",
					"typescriptreact",
					"css",
				},
			})

			vim.lsp.config("emmet_ls", {
				capabilities = capabilities,
				filetypes = {
					"html",
					"css",
					"javascriptreact",
					"typescriptreact",
				},
			})

			vim.lsp.config("cssls", {
				capabilities = capabilities,
			})

			vim.lsp.config("html", {
				capabilities = capabilities,
			})

			vim.lsp.config("sqls", {
				capabilities = capabilities,
			})

			vim.lsp.enable({
				"lua_ls",
				"ts_ls",
				"pyright",
				"ruff",
				"tailwindcss",
				"emmet_ls",
				"cssls",
				"html",
				"sqls",
			})
		end,
	},

	-- Mason (LSP installer)
	{
		"williamboman/mason.nvim",
		config = true,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "mason.nvim" }, --added this
	},

	--nvim-tree

	{
		"nvim-tree/nvim-web-devicons",
	},

	--autopairs and autotag

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
	},
}

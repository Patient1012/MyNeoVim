vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Bootstrap pack.nvim using Neovim's native vim.pack (0.12+).
vim.pack.add({ { src = "https://github.com/igmrrf/pack.nvim", branch = "main" } })
vim.cmd.packadd("pack.nvim")

require("pack").setup({
	performance = {
		vim_loader = true,
	},
	ui = {
		border = "rounded",
		auto_open = true,
		silent = nil,
		filter = "default",
		icons = {
			loaded = "●",
			not_loaded = "○",
			error = "✖",
			sync = "↺",
			queued = "◌",
		},
	},
	plugins = {
		{ "igmrrf/pack.nvim",                          branch = "main" },
		-- dependencies
		{ "nvim-lua/plenary.nvim" },
		{ "nvim-tree/nvim-web-devicons" },
		-- lsp & completion
		{ "neovim/nvim-lspconfig" },
		{ "williamboman/mason.nvim" },
		{ "williamboman/mason-lspconfig.nvim" },
		{ "hrsh7th/nvim-cmp" },
		{ "hrsh7th/cmp-nvim-lsp" },
		{ "hrsh7th/cmp-buffer" },
		{ "hrsh7th/cmp-path" },
		{ "nvim-treesitter/nvim-treesitter",           build = ":TSUpdate" },
		-- editing & ui
		{ "windwp/nvim-autopairs" },
		{ "MeanderingProgrammer/render-markdown.nvim" },
		{ "ellisonleao/gruvbox.nvim",                  priority = 1000 },
		{ "NStefan002/screenkey.nvim",                 version = "*" },
		{ "nvim-lualine/lualine.nvim" },
		{ "nvim-telescope/telescope.nvim",             branch = "master" },
		{ "mbbill/undotree" },
		{ "nvim-telescope/telescope-file-browser.nvim" },
		{ "ThePrimeagen/99" },
		-- { "ThePrimeagen/harpoon", branch = "harpoon2" },
		{ "folke/snacks.nvim" },
	},
})

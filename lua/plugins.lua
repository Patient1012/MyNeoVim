local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out,                            "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Set these before loading lazy.nvim so that mappings are correct.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("lazy").setup({
	{
		"NStefan002/screenkey.nvim",
		lazy = false,
		version = "*",
		-- or branch = "main", to use the latest commit
	},
	{
		"nvim-telescope/telescope.nvim",
		-- 0.1.8 calls nvim-treesitter APIs removed in nvim-treesitter 2.x; master
		-- uses Neovim's native treesitter API instead.
		branch = "master",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	{
		"ThePrimeagen/99",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	{
		"m4xshen/autoclose.nvim",
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
		},
	},
	{
		"folke/snacks.nvim",
	},
	{
		"MeanderingProgrammer/markdown.nvim",
		main = "render-markdown",
		opts = {
			anti_conceal = {
				enabled = true,
				ignore = {},
			},
		},
	},
	{ "ellisonleao/gruvbox.nvim", priority = 1000 },
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
	},
	{
		"nvim-lualine/lualine.nvim",
		lazy = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
	{
		"theprimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
}, {
	checker = { enabled = true },
})

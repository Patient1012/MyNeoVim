return {
	"nvim-lualine/lualine.nvim",
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local theme = vim.tbl_deep_extend("force", require("lualine.themes.gruvbox"), {
			normal  = { a = { fg = "#1e1e2e", bg = "#fabd2f", gui = "bold" } },
			insert  = { a = { fg = "#1e1e2e", bg = "#b8bb26", gui = "bold" } },
			visual  = { a = { fg = "#1e1e2e", bg = "#d3869b", gui = "bold" } },
			replace = { a = { fg = "#1e1e2e", bg = "#83a596", gui = "bold" } },
			command = { a = { fg = "#1e1e2e", bg = "#a89984", gui = "bold" } },
		})

		require("lualine").setup({
			options = {
				theme = theme,
				component_separators = { left = "|", right = "" },
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = { "filetype" },
				lualine_y = { "location" },
				lualine_z = {},
			},
		})
	end,
}

local parsers = {
	"lua", "vim", "vimdoc", "javascript", "python", "rust",
	"go", "c", "cpp", "html", "dart", "css", "json", "yaml", "markdown", "bash",
}

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		-- nvim-treesitter 2.x no longer supports ensure_installed/auto_install.
		local installed = ts.get_installed("parsers")
		local missing = vim.tbl_filter(function(lang)
			return not vim.list_contains(installed, lang)
		end, parsers)
		if #missing > 0 then
			ts.install(missing)
		end

		-- nvim-treesitter 2.x no longer enables highlighting/folds/indent by itself.
		-- Start the parser for each filetype and wire up the Neovim 0.12 built-ins.
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(ev)
				local ok = pcall(vim.treesitter.start, ev.buf, vim.bo[ev.buf].filetype)
				if not ok then
					return
				end
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
				vim.wo.foldmethod = "expr"
				vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}

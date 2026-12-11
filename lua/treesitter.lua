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

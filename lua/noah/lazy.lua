local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "nvim-telescope/telescope.nvim", tag = "0.1.8", dependencies = { "nvim-lua/plenary.nvim" } },
  { "ellisonleao/gruvbox.nvim", priority = 1000 , config = true, opts = ...},
   {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate'},
  {'theprimeagen/harpoon'}

}, {
  checker = { enabled = true },
})

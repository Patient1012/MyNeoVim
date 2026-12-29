-- Neovim 0.13 ships a built-in directory browser (runtime/plugin/dir.lua) that
-- claims `nvim .` before netrw's FileExplorer autocmds can. Disable it so
-- netrw handles directories again (see :h g:loaded_nvim_dir_plugin).
vim.g.loaded_nvim_dir_plugin = 1

require("plugins")
require("remap")
require("set")
require("lsp.format")

vim.g.mapleader = " "
vim.keymap.set("n" ,"<leader>pv", vim.cmd.Ex)

-- movement with J and K in v mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- cursor stays middle
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")


vim.keymap.set("n", "<leader>fc", function()
    vim.lsp.buf.format()
end, { desc = "Format file" })

require("snacks").setup({
	dashboard = require("dashboard"),
})

-- Reopen the startup dashboard after Neovim has finished starting.
vim.keymap.set("n", "<leader>db", function()
	require("snacks").dashboard()
end, { desc = "Open dashboard" })

vim.keymap.set("n", "<space>ft", function()
	require("telescope").extensions.file_browser.file_browser({
		path = "%:p:h",
		select_buffer = true,
		grouped = true,
		hidden = true,
		respect_gitignore = false,
	})
end, { desc = "Telescope file browser" })

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if vim.fn.argc() == 1 and vim.fn.argv(0) == "," then
			local dir = vim.fn.getcwd()
			vim.schedule(function()
				pcall(vim.api.nvim_buf_delete, 0, { force = true })
				require("telescope").extensions.file_browser.file_browser({
					path = dir,
					cwd = dir,
					grouped = true,
					hidden = true,
					respect_gitignore = false,
				})
			end)
		end
	end,
})

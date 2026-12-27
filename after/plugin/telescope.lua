local function grep_picker(picker, opts)
	if vim.fn.executable("rg") ~= 1 then
		vim.notify("ripgrep (rg) is required for Telescope grep pickers", vim.log.levels.WARN)
		return
	end
	require("telescope.builtin")[picker](opts or {})
end

local actions = require("telescope.actions")

require("telescope").setup({
	defaults = {
		mappings = {
			i = {
				["<C-j>"] = actions.move_selection_next,
				["<C-k>"] = actions.move_selection_previous,
			},
		},
	},
	extensions = {
		file_browser = {
			hijack_netrw = false,
			grouped = true,
			hidden = true,
			respect_gitignore = false,
		},
	},
})

require("telescope").load_extension("file_browser")

vim.keymap.set("n", "<leader>ff", function()
	require("telescope.builtin").find_files()
end, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>fg", function()
	local is_git = vim.fn.system("git rev-parse --is-inside-work-tree 2>/dev/null"):match("true")
	if is_git then
		require("telescope.builtin").git_files()
	else
		require("telescope.builtin").find_files()
	end
end, { desc = "Telescope git files (falls back to find files)" })

vim.keymap.set("n", "<leader>fw", function()
	local search = vim.fn.input("Grep > ")
	if search ~= "" then
		grep_picker("grep_string", { search = search })
	end
end, { desc = "Telescope grep string" })

vim.keymap.set("n", "<leader>pg", function()
	grep_picker("live_grep")
end, { desc = "Telescope live grep" })

vim.keymap.set("n", "<leader>fb", function()
	require("telescope.builtin").buffers()
end, { desc = "Telescope buffers" })

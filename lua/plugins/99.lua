return {
	"ThePrimeagen/99",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		-- 99 by ThePrimeagen -- AI client for Neovim
		local _99 = require("99")

		-- For logging that is to a file if you wish to trace through requests
		-- for reporting bugs. This is for more debugging purposes; rely on the
		-- provided logging mechanisms within 99 otherwise.
		local cwd = vim.uv.cwd()
		local basename = vim.fs.basename(cwd)
		_99.setup({
			-- provider = _99.Providers.ClaudeCodeProvider, -- default: OpenCodeProvider
			model = "openrouter/nvidia/nemotron-3.5-super-vl:free",
			logger = {
				level = _99.DEBUG,
				path = "/tmp/" .. basename .. ".99.debug",
				print_on_error = true,
			},
			-- When setting this to something that is not inside the CWD, tools
			-- such as claude code or opencode will have permission issues and
			-- generation will fail.
			tmp_dir = "./tmp",

			--- Completions: #rules and @files in the prompt buffer
			completion = {
				--- A list of folders where you have your own SKILL.md
				--- Expected format: /path/to/dir/<skill_name>/SKILL.md
				custom_rules = {
					"scratch/custom_rules/",
				},

				--- Configure @file completion (all fields optional, sensible defaults)
				files = {
					-- enabled = true,
					-- max_file_size = 102400,     -- bytes, skip files larger than this
					-- max_files = 5000,            -- cap on total discovered files
					-- exclude = { ".env", ".env.*", "node_modules", ".git", ... },
				},

				--- What autocomplete engine to use. Defaults to native (built-in).
				--- "native" (default), "cmp", or "blink"
				source = "native",
			},

			--- md_files is a list of files to look for and auto add based on the
			--- location of the originating request. That means if you are at
			--- /foo/bar/baz.lua the system will automagically look for:
			--- /foo/bar/AGENT.md and /foo/AGENT.md (assuming /foo is project root).
			md_files = {
				"AGENT.md",
			},
		})

		-- take extra note that visual selection only works in v mode.
		-- technically whatever your last visual selection is will be used, so this is
		-- set to visual mode so you don't screw up and use an old visual selection.
		vim.keymap.set("v", "<leader>9v", function()
			_99.visual()
		end)

		-- if you have a request you don't want to make any changes, just cancel it.
		vim.keymap.set("n", "<leader>9x", function()
			_99.stop_all_requests()
		end)

		vim.keymap.set("n", "<leader>9s", function()
			_99.search()
		end)
	end,
}

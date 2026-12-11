local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Set these before loading lazy.nvim so that mappings are correct.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local parsers = {
    "lua", "vim", "vimdoc", "javascript", "python", "rust",
    "go", "c", "cpp", "html", "css", "json", "yaml", "markdown", "bash",
}

require("lazy").setup({
    {
        "nvim-telescope/telescope.nvim",
        -- 0.1.8 calls nvim-treesitter APIs removed in nvim-treesitter 2.x; master
        -- uses Neovim's native treesitter API instead.
        branch = "master",
        dependencies = { "nvim-lua/plenary.nvim" },
    },
    {
        "m4xshen/autoclose.nvim",
        opts = {},
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },

        config = function()
            require("lsp")
        end,
    },
    {
        "folke/snacks.nvim",
        opts = {
            dashboard = require("dashboard"),
        },
    },
    {
        "MeanderingProgrammer/markdown.nvim",
        main = "render-markdown",
        opts = {
            anti_conceal = {
                enabled = true,
                ignore = {},
            },
        },
    },
    { "ellisonleao/gruvbox.nvim", priority = 1000, config = true },
    {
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
        end,
    },
    {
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
    },
    {
        "theprimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local harpoon = require("harpoon")
            harpoon:setup({ settings = { save_on_toggle = false, sync_on_ui_close = false } })

            vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon add file" })
            vim.keymap.set("n", "<leader>hl", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
                { desc = "Harpoon toggle menu" })

            vim.keymap.set("n", "<leader>h1", function() harpoon:list():select(1) end, { desc = "Harpoon file 1" })
            vim.keymap.set("n", "<leader>h2", function() harpoon:list():select(2) end, { desc = "Harpoon file 2" })
            vim.keymap.set("n", "<leader>h3", function() harpoon:list():select(3) end, { desc = "Harpoon file 3" })
            vim.keymap.set("n", "<leader>h4", function() harpoon:list():select(4) end, { desc = "Harpoon file 4" })
        end,
    },
}, {
    checker = { enabled = true },
})

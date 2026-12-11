-- Custom snacks.nvim dashboard shown on startup when no file is given.
local function telescope(builtin, opts)
    return function()
        require("telescope.builtin")[builtin](opts)
    end
end

return {
    enabled = true,
    width = 60,
    preset = {
        header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
        keys = {
            { icon = "\u{f15b} ", key = "f", desc = "Find File", action = telescope("find_files") },
            { icon = "\u{f002} ", key = "g", desc = "Live Grep", action = telescope("live_grep") },
            {
                icon = "\u{f15c} ",
                key = "w",
                desc = "Grep Word",
                action = function()
                    local search = vim.fn.input("Grep > ")
                    if search ~= "" then
                        telescope("grep_string", { search = search })()
                    end
                end,
            },
            { icon = "\u{f03a} ", key = "b", desc = "Buffers", action = telescope("buffers") },
            { icon = "\u{f067} ", key = "n", desc = "New File", action = ":ene | startinsert" },
            {
                icon = "\u{f013} ",
                key = "c",
                desc = "Config",
                action = telescope("find_files", { cwd = vim.fn.stdpath("config") }),
            },
            {
                icon = "\u{f13d} ",
                key = "h",
                desc = "Harpoon",
                action = function()
                    local harpoon = require("harpoon")
                    harpoon.ui:toggle_quick_menu(harpoon:list())
                end,
            },
            { icon = "\u{f0ad} ", key = "m", desc = "Mason", action = ":Mason" },
            { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
            { icon = "\u{f08b} ", key = "q", desc = "Quit", action = ":qa" },
        },
    },
    sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
    },
}

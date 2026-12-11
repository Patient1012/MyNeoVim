vim.g.netrw_banner = 0

local group = vim.api.nvim_create_augroup("NetrwIcons", {
    clear = true,
})

local ns = vim.api.nvim_create_namespace("NetrwIcons")

local hints = {
    { "-", "prevoius dir" },
    { "%", "new file" },
    { "d", "new dir" },
    { "D", "delete" },
    { "R", "rename" },
}

local function winbar()
    local parts = {}
    for _, hint in ipairs(hints) do
        local key = hint[1]:gsub("%%", "%%%%")
        parts[#parts + 1] = "%#Special#" .. key .. "%#Comment# " .. hint[2]
    end
    return " " .. table.concat(parts, "  ") .. " "
end

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "netrw",
    callback = function()
        local buf = vim.api.nvim_get_current_buf()
        local win = vim.api.nvim_get_current_win()

        vim.schedule(function()
            if not vim.api.nvim_buf_is_valid(buf) then
                return
            end

            if vim.bo[buf].filetype ~= "netrw" then
                return
            end

            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_set_option_value("winbar", winbar(), { win = win })
            end

            local has_devicons, devicons = pcall(require, "nvim-web-devicons")
            if not has_devicons then
                return
            end

            local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

            vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

            for i, line in ipairs(lines) do
                local name = line:match("([^/%s]+)/*$")
                local is_dir = line:match("/%s*$") ~= nil
                if name and not is_dir then
                    local icon, hl = devicons.get_icon(name)

                    if icon then
                        local start = line:find(name, 1, true)
                        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, start - 1, {
                            virt_text = { { icon .. " ", hl } },
                            virt_text_pos = "inline",
                        })
                    end
                end
            end
        end)
    end,
})

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "FileType" }, {
    group = group,
    callback = function()
        if vim.bo.filetype ~= "netrw" then
            vim.wo.winbar = ""
        end
    end,
})

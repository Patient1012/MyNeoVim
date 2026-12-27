vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
    },
    filetypes = { "c", "cpp", "objc", "objcpp" },
    root_markers = { ".git", ".clang-format" },
})

vim.lsp.enable("clangd")

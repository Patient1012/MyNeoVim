local M = {}

M.clang_format = {
    BasedOnStyle = "LLVM",
    UseTab = "Always",
    IndentWidth = 4,
    TabWidth = 4,
    BreakBeforeBraces = "Custom",
    BraceWrapping = {
        AfterControlStatement = "Never",
        BeforeElse = true,
    },
}

return M

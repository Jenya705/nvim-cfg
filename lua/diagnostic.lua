vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN]  = "W",
            [vim.diagnostic.severity.INFO]  = "I",
            [vim.diagnostic.severity.HINT]  = "H",
        }
    },
    -- float = {
    --     source = true,
    --     header = "Diagnostics:",
    --     prefix = " ",
    --     border = "single",
    --     max_height = 10,
    --     max_width = 130,
    --     close_events = { "CursorMoved", "BufLeave", "WinLeave", "InsertEnter" },
    -- },
})

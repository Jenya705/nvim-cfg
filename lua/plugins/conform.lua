return {
    {
        'stevearc/conform.nvim',
        opts = {
            formatters_by_ft = {
                rust = { 'rustfmt', lsp_format = 'fallback' },
                cpp = { 'clang-format' },
                cmake = { 'cmakelang' },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },
}

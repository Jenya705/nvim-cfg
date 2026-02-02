return {
    {
        'nvim-lua/plenary.nvim',
    },
    {
        'nvim-telescope/telescope-fzf-native.nvim',
        build = 'make',
    },
    {
        'nvim-telescope/telescope.nvim',
        tag = '*',
        opts = {
            defaults = {
                file_ignore_patterns = {
                    "node_modules",
                    ".git",
                    "target",
                },
            },
            pickers = {
                find_files = {
                    hidden = true,
                },
                grep_string = {
                    additional_args = { '--hidden' },
                },
                live_grep = {
                    additional_args = { '--hidden' },
                },
            }
        },
    },
}

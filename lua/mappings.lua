local telescope = require('telescope.builtin')

vim.keymap.set('n', '<leader>ff', telescope.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', telescope.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', telescope.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', telescope.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fp', telescope.builtin, { desc = 'Telescope builtin' })

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function()
        vim.keymap.set('n', '<leader>k', vim.lsp.buf.hover, { desc = 'LSP hover', buffer = true })
        vim.keymap.set('n', '<leader>r', telescope.lsp_references, { desc = 'LSP references', buffer = true })
        vim.keymap.set('n', 'gi', telescope.lsp_implementations, { desc = 'LSP goto implementation', buffer = true })
        vim.keymap.set('n', 'gtd', vim.lsp.buf.type_definition, { desc = 'LSP goto type definition', buffer = true })
        vim.keymap.set('n', 'gd', telescope.lsp_definitions, { desc = 'LSP goto definition', buffer = true })
        vim.keymap.set('n', '<Space>r', vim.lsp.buf.rename, { desc = 'LSP rename', buffer = true })
        vim.keymap.set('n', '<Space>a', vim.lsp.buf.code_action, { desc = 'LSP code action', buffer = true })
        vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Diagnostic open', buffer = true })

        vim.keymap.set('n', '<leader>fs', telescope.lsp_dynamic_workspace_symbols, { desc = 'LSP workspace symbols' })
        vim.keymap.set('n', '<leader>fd', telescope.diagnostics, { desc = 'LSP diagnostics' })
    end,
})

vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])

function run_runcpp()
    vim.opt.splitbelow = true
    vim.opt.splitright = true
    vim.cmd('new')
    vim.cmd('resize 20')
    vim.cmd('wa')
    vim.cmd('term ./runcpp')
end

vim.keymap.set('n', '<F10>', run_runcpp, { desc = 'runs runcpp file' });

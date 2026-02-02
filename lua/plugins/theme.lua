local themes = {}

for _, style in pairs({
    'dark',
    'darker',
    'cool',
    'deep',
    'warm',
    'warmer'
})
do
    table.insert(themes, {
        name = string.format('onedark %s', style),
        colorscheme = 'onedark',
        before = string.format([[
            require('onedark').setup({
                style = '%s'
            })
        ]], style),
    })
end

for _, background in pairs({
    'dark',
    'light',
})
do
    for _, contrast in pairs({
        'hard',
        'soft',
    })
    do
        table.insert(themes, {
            name = string.format('gruvbox %s %s', contrast, background),
            colorscheme = 'gruvbox',
            before = string.format([[
                require('gruvbox').setup({
                    contrast = '%s',
                })
                vim.o.background = '%s'
            ]], contrast, background),
        })
    end
end

table.insert(themes, {
    name = 'eldritch',
    colorscheme = 'eldritch',
})

return {
    {
        'navarasu/onedark.nvim',
        priority = 1000,
    },
    {
        'ellisonleao/gruvbox.nvim',
        priority = 1000,
    },
    {
        'eldritch-theme/eldritch.nvim',
        priority = 1000,
        opts = {},
    },
    {
        'zaldih/themery.nvim',
        priority = 999,
        opts = {
            themes = themes,
            livePreview = true,
        },
    },
}

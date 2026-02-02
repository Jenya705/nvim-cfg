return {
    {
        'luukvbaal/statuscol.nvim',
        config = function()
            local builtin = require("statuscol.builtin")
            require('statuscol').setup({
                relculright = false,
                segments = {
                    {
                        sign = { namespace = { '.*', name = '.*', auto = true, } },
                    },
                    {
                        text = { builtin.lnumfunc, " " },
                        click = "v:lua.ScLa"
                    },
                    {
                        text = { builtin.foldfunc, " " },
                        condition = { true, builtin.not_empty },
                        click = "v:lua.ScFa"
                    },
                },
            })
        end,
    },
}

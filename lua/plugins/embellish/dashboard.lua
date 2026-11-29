---@type vim.pack.Spec
return {
    src = T.gh('nvimdev', 'dashboard-nvim'),
    data = {
        event = 'VimEnter',
        opts = function ()
            require('dashboard').setup({
                theme = 'hyper',
                config = {
                    header = {
                        '                  < Welcome >                     ',
                        '             /*  TERMINAL IS ALL  */              ',
                        '         _____       ______                       ',
                        '        / ___/__  __/ / __/________ __  __        ',
                        '        \\__ \\/ / / / / /_/ ___/ __ `/ |/_/      ',
                        '       ___/ / /_/ / / __/ /  / /_/ />  <          ',
                        '      /____/\\__, /_/_/ /_/   \\__,_/_/|_|        ',
                        '           /____/                                 ',
                        '>_               -- Out of World --             >_'
                    },
                    week_header = {
                        enable = true
                    },
                    shortcut = {
                        { desc = "󰚰 Update", group = '@property', action = 'lua vim.pack.update()', key = 'u' },
                        {
                            icon = ' ',
                            icon_hl = '@variable',
                            desc = 'Files',
                            group = 'Label',
                            action = 'Fzf_lua files',
                            key = 'f'
                        },
                        {
                            desc = '󰫳 Fzf',
                            group = 'DiagnosticHint',
                            action = 'FZF',
                            key = 'a'
                        },
                        {
                            desc = ' Nvim Config Files',
                            group = 'Number',
                            action = 'e $HOME/.config/nvim',
                            key = 'd'
                        }
                    },
                    footer = {
                        '                 Ciallo ~( <·w< )^*               '
                    }
                }
            })
            vim.api.nvim_set_hl(0, 'DashboardHeader', { link = 'Title' })
            vim.api.nvim_set_hl(0, 'DashboardProjectTitle', { link = 'Keyword' })
            vim.api.nvim_set_hl(0, 'DashboardMruTitle', { link = 'Boolean' })
            vim.api.nvim_set_hl(0, 'DashboardShortCut', { link = 'Type' })
        end
    }
}

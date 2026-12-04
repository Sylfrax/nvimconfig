---@type vim.pack.Spec
return {
    {
        src = T.gh('olimorris', 'onedarkpro.nvim'),
        data = {
            opts = function ()
                require('onedarkpro').setup({
                    theme = theme
                })

                vim.cmd.colorscheme('onedark')
            end
        }
    },
    {
        src = T.gh('folke', 'tokyonight.nvim'),
        data = {
            opts = function ()
                require('tokyonight').setup({
                    styles = {
                        comments = { italic = false },
                        keywords = { italic = false }
                    }
                })
                vim.cmd.colorscheme('tokyonight-storm')
            end
        }
    }
}

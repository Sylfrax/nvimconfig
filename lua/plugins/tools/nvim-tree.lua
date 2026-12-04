---@type vim.pack.Spec
return {
    src = T.gh('nvim-tree', 'nvim-tree.lua'),
    data = {
        event = 'UiEnter',
        defer = 10,
        opts = function ()
            require('nvim-tree').setup({
                view = { width = 30 },
                filters = { dotfiles = true },
            })
            vim.keymap.set('n', '<Leader>nt', '<CMD>NvimTreeToggle<CR>', { desc = '打开/关闭文件树' })
            vim.keymap.set('n', '<Leader>nf', '<CMD>NvimTreeFocus<CR>', { desc = '打开/聚焦文件树' })
        end
    }
}

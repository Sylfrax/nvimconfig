return {
    src = T.gh('kawre', 'leetcode.nvim'),
    data = {
        cmd = "Leet",
        opts = function ()
            require('leetcode').setup({
                lang = 'cs',
            })
        end
    }
}

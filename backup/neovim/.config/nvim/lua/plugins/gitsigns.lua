-- variables
local ok, gitsigns = pcall(require, 'gitsigns')
if not ok then return end

gitsigns.setup {
    signs = {
        add = { text = '+' }, 
        change = { text = '~' }, 
        delete = { text = '_' }, 
        topdelete = { text = '‾' }, 
        changedelete = { text = '~' }, 
    },
    on_attach = function(bufnr)
        vim.keymap.set('n', ']c', function()
            if vim.wo.diff then
                vim.cmd.normal { ']c', bang = true }
            else
                gitsigns.nav_hunk 'next'
            end
        end)
        vim.keymap.set('n', '[c', function()
            if vim.wo.diff then
                vim.cmd.normal { '[c', bang = true }
            else
                gitsigns.nav_hunk 'prev'
            end
        end)
    end
}

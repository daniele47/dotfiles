-- pack lock file is state, NOT config!
vim.o.packlockfile = vim.fs.joinpath(vim.fn.stdpath("state"), "nvim-pack-lock.json")

-- declare plugins
local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add {
    -- gitsigns
    gh 'lewis6991/gitsigns.nvim',
    -- telescope
    gh 'nvim-lua/plenary.nvim',
    gh 'nvim-telescope/telescope.nvim',
    gh 'nvim-telescope/telescope-ui-select.nvim',
    -- treesitter
    gh 'nvim-treesitter/nvim-treesitter',
    -- oil
    gh 'stevearc/oil.nvim',
    -- lsp
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    -- blink
    gh 'saghen/blink.cmp',
    gh "saghen/blink.lib",
    gh "L3MON4D3/LuaSnip",
    gh "rafamadriz/friendly-snippets",
}

-- run on plugin install/update
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        local name = ev.data.spec.name
        local kind = ev.data.kind
        if kind ~= 'install' and kind ~= 'update' then return end
        -- rebuild treesitter binaries
        if name == 'nvim-treesitter' then
            if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
            vim.cmd 'TSUpdate'
        end
    end,
})

-- configure plugins
require('plugins.gitsigns')
require('plugins.telescope')
require('plugins.treesitter')
require('plugins.oil')
require('plugins.lsp')
require('plugins.blink')

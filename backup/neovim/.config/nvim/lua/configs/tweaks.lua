-- faster startup
vim.loader.enable()

-- configure diagnostics
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    float = { border = 'single', source = 'if_many' },
    signs = true,
    underline = { severity = { min = vim.diagnostic.severity.WARN } },
    virtual_text = true, 
    virtual_lines = false,
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float {
                bufnr = bufnr,
                scope = 'cursor',
                focus = false,
            }
        end,
    },
})

-- configure lsp floating windows
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
    opts = opts or {}
    opts.border = opts.border or "single"
    opts.max_width = opts.max_width or 100
    opts.max_height = opts.max_height or 15
    return orig_util_open_floating_preview(contents, syntax, opts, ...)
end

-- keymap to format current file
vim.keymap.set({ "n", "i" }, "<A-t>", vim.lsp.buf.format)

-- additional keymaps for buffers with lsp attached
vim.api.nvim_create_autocmd("LspAttach", {
    desc = "Create keymaps for buffers with lsp attached",
    callback = function(event)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = event.buf })
    end,
})

-- highlight when yanking text
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

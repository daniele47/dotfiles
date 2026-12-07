-- setup function
local ok, telescope = pcall(require, "telescope")
if not ok then return end
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")
telescope.setup({
    defaults = {
        mappings = {
            i = {
                ["<esc>"] = actions.close,
                ["<C-c>"] = actions.close,
                ["<a-f>"] = function() require("telescope.builtin").find_files() end,
            },
            n = {
                ["<esc>"] = actions.close,
                ["<C-c>"] = actions.close,
            },
        },
    },
})

-- lazy keymaps
vim.keymap.set({ 'n', 'i' }, '<A-a>', function() builtin.builtin() end)
vim.keymap.set({ 'n', 'i' }, '<A-h>', function() builtin.help_tags() end)
vim.keymap.set({ 'n', 'i' }, '<A-f>', function() builtin.find_files() end)
vim.keymap.set({ 'n', 'i' }, '<A-s-f>', function() builtin.find_files({ file_ignore_patterns = { "%.git/" }, hidden = true }) end)
vim.keymap.set({ 'n', 'i' }, '<A-b>', function() builtin.buffers() end)
vim.keymap.set({ 'n', 'i' }, '<A-s-b>', function() builtin.buffers({ only_cwd = true, }) end)
vim.keymap.set({ 'n', 'i' }, '<A-s-g>', function() builtin.grep_string() end)
vim.keymap.set({ 'n', 'i' }, '<A-g>', function() builtin.live_grep() end)

-- variables
local ok, telescope = pcall(require, "telescope")
if not ok then return end
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")
local themes = require("telescope.themes")
local ignore_patterns = { "%.git/", "node_modules/", "__pycache__/", "%.venv/", "venv/", "target/", "dist/", "build/", "%.swp$" }
local dropdown_opts = { layout_config = { width = 0.5, height = 0.5 }, preview = false }

-- setup telescope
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
    extensions = {
        ['ui-select'] = { themes.get_dropdown(dropdown_opts) },
    },
})

-- keymaps
vim.keymap.set({ 'n', 'i' }, '<A-a>', function() builtin.builtin() end)
vim.keymap.set({ 'n', 'i' }, '<A-h>', function() builtin.help_tags() end)
vim.keymap.set({ 'n', 'i' }, '<A-f>', function() builtin.find_files() end)
vim.keymap.set({ 'n', 'i' }, '<A-s-f>', function() builtin.find_files({ file_ignore_patterns = ignore_patterns, hidden = true }) end)
vim.keymap.set({ 'n', 'i' }, '<A-b>', function() builtin.buffers() end)
vim.keymap.set({ 'n', 'i' }, '<A-s-b>', function() builtin.buffers({ only_cwd = true, }) end)
vim.keymap.set({ 'n', 'i' }, '<A-s-g>', function() builtin.grep_string() end)
vim.keymap.set({ 'n', 'i' }, '<A-g>', function() builtin.live_grep() end)
vim.keymap.set('n', '<a-/>', function() builtin.current_buffer_fuzzy_find(themes.get_dropdown(dropdown_opts)) end)

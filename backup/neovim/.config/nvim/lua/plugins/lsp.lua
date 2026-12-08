local ok, mason = pcall(require, "mason")
if not ok then return end
local mason_lspconfig = require('mason-lspconfig')

-- setup plugins
mason.setup {}
mason_lspconfig.setup {}

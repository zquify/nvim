-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")

-- Plugin manager
require("config.lazy")

-- Commands
vim.cmd([[cabbrev web terminal w3m https://duckduckgo.com]])

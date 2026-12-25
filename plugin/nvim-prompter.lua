local window = require "window"
local api = require "api"

vim.api.nvim_create_user_command('PrompterOpenWin', window.createWindow, {})

--api.openrouterArgs("How many r's are in strawberry?")

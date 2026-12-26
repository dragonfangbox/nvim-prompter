if vim.g.loaded_nvim_prompter then
	return
end

vim.g.loaded_nvim_prompter = true

local window = require "window"
local api = require "api"

vim.api.nvim_create_user_command('PrompterOpenWin', window.createWindow, {})

api.sendRequest("How many r's are in strawberry?")

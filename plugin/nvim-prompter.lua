local window = require "window"
local api = require "api"
local config = require "config"

vim.api.nvim_create_user_command('PrompterOpenWin', window.createWindow, {})

if not config.checkForConfig() then
	config.createConfig()
end

config.parseConfig()

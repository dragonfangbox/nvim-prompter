if vim.g.loaded_nvim_prompter then
	return
end

vim.g.loaded_nvim_prompter = true

local window = require("window")
local api = require("api")

local function sendPrompt(prompt)
	window.history.append(true, prompt) 
	api.sendRequest(window.history.messages)
	vim.schedule(window.displayHistory)
end

vim.api.nvim_create_user_command('Prompter', window.openWindow, {})
vim.api.nvim_create_user_command('PrompterWriteHistory', window.displayHistory, {})
vim.api.nvim_create_user_command('PrompterSendPrompt', function(opts) 
	-- opts.args is the command line argument, the prompt.
	sendPrompt(tostring(opts.args))
end, {nargs = 1})

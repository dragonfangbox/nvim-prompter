if vim.g.loaded_nvim_prompter then
	return
end

vim.g.loaded_nvim_prompter = true

local window = require("window")
local api = require("api")

local function sendPrompt(prompt)
	api.sendRequest(prompt, window.history)
end

-- changes ':w' to send a prompt
vim.api.nvim_create_autocmd("BufWriteCmd", {
	buffer = window.buffer,
	callback = function()
		local prompt = window.getPrompt()
		if prompt == 0 then
			vim.notify("No prompt found!", vim.log.levels.ERROR)
			return
		end

		api.sendRequest(prompt, window.history)
	end
})

vim.api.nvim_create_user_command('Prompter', window.openWindow, {})
vim.api.nvim_create_user_command('PrompterWriteHistory', window.refreshHistory, {})
vim.api.nvim_create_user_command('PrompterSendPrompt', function(opts)
	-- opts.args is the command line argument, the prompt.
	sendPrompt(tostring(opts.args))
end, {nargs = 1})

window.refreshHistory()

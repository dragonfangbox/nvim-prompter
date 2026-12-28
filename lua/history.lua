local config = require("nvim-prompter").config

local M = {}

function M.new()
	local self = {
		messages = {
			{
				role = "system",
				content = config.systemPrompt
			},
		}
	}

	--@param user bool
	--@param text string
	function self.append(user, text)
		if user then
			table.insert(self.messages, {role = "user", content = text})
		else
			table.insert(self.messages, {role = "assistant", content = text})
		end
	end

	function self.clear()
		self.messages = {
			{
				role = "system",
				content = config.systemPrompt
			},
		}

	end

	return self
end


return M

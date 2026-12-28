local M = {}

function M.new()
	local self = {
		messages = {
			-- test history
			{
				role = "user",
				content = "How many r's are in strawberry???",
			},
		}
	}

	--@param user bool
	--@param text string
	function self.appendHistory(user, text)
		if user then
			table.insert(self.history, {role = "user", content = text,})
		else
			table.insert(self.history, {role = "system", content = text,})
		end
	end

	function self.clear()
		self.messages = {}
	end

	return self
end


return M

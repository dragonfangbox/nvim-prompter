local M = {}

function M.new()
	local self = {
		messages = {}
	}

	--@param user bool
	--@param text string
	function self.appendHistory(user, text)
		if user then
			table.insert(M.history, {role = "user", content = text,})
		else
			table.insert(M.history, {role = "system", content = text,})
		end
	end

	function self.clear()
		self.messages = {}
	end

end


return M

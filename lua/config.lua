local M = {
	
}

function M.checkForConfig()
	local config = io.open("config", "r")
	if config == nil then
		return false 
	end
	
	return true
end


return M

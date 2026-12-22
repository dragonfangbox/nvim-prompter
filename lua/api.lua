local config = require("nvim-prompter").config

local M = {

}

--[[
	code to turn a lua dict into json, example here is used to request from openrouter,
	along with these 2 headers:
	    -H "Content-Type: application/json" 
		-H "Authorization: Bearer $OPENROUTER_API_KEY"
		^
	local cmd = vim.json.encode({
		model = "openrouter/" .. config.model,
		messages = {
			{
				role = "user",
				content = prompt,
			}
		},
	})

--]]

function M.curl(url, exit_fn)
	vim.system({"curl", "-fsSL", url}, { text = true, stderr = false }, exit_fn)
end


return M

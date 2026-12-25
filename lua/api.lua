local config = require("nvim-prompter").config

local M = {

}

--[[
	code to turn a lua dict into json, example here is used to request from openrouter,
	along with this URL and these 2 headers:
		URL: https://openrouter.ai/api/v1/chat/completions 
	    -H "Content-Type: application/json" 
		-H "Authorization: Bearer $OPENROUTER_API_KEY"
		
	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
		messages = {
			{
				role = "user",
				content = prompt,
			}
		},
	})

--]]

local function test(obj)
	vim.print(obj.stderr)
	vim.print(obj.stdout)
end

function M.openrouterArgs(prompt)
	local args = [[
		https://openrouter.ai/api/v1/chat/completions
	    -H "Content-Type: application/json" 
		-H "Authorization: Bearer "]] .. config.api_key

	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
		messages = {
			{
				role = "user",
				content = prompt,
			},
		},
	})

	vim.system({
		"curl",
		"-fsSL",
		"https://openrouter.ai/api/v1/chat/completions",
	    "-H", "Content-Type: application/json",
		"-H", "Authorization: Bearer " .. config.api_key,
		"-d", json},
		{ text = true, stderr = true}, test)
end

function M.curl(url, exit_fn)
	vim.system({"curl", "-fsSL", url}, { text = true, stderr = false }, exit_fn)
end


return M

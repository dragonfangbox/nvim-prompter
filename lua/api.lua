local config = require("nvim-prompter").config
-- later, each window will hold its chat history. use the window's history 
-- for the "messages" field in the json
-- local window = require("window")

local M = {

}

local function test(obj)
	vim.print(obj.stderr)
	local json = vim.json.decode(obj.stdout)
	vim.print(json.choices[1].message.content)
end

function M.openrouterArgs(prompt)
	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
		messages = {
			{
				role = "user",
				content = prompt,
			},
		},
	})

	return {
		"curl",
		"-FsSl",
		"https://openrouter.ai/api/v1/chat/completions",
	    "-H", "Content-Type: application/json",
		"-H", "Authorization: Bearer " .. config.api_key,
		"-d", json
		}
end

return M

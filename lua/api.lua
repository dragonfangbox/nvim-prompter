local config = require("nvim-prompter").config
-- local window = require("window")

local M = {

}

local function test(obj)
	vim.print(obj.stderr)
	local json = vim.json.decode(obj.stdout)
	vim.print(json.choices[1].message.content)
end

-- later, each window will hold its chat history. use the window's history 
-- for the "messages" field in the json
local function openrouterArgs(prompt)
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
		"-FsSL",
		"https://openrouter.ai/api/v1/chat/completions",
	    "-H", "Content-Type: application/json",
		"-H", "Authorization: Bearer " .. config.api_key,
		"-d", json
		}
end

local apiDict = {
	openrouter = openrouterArgs,
}

function M.sendRequest(x)
	local provider = apiDict[config.provider]

	if provider then
		vim.system(provider(x), {silent = true}, test)
	end
end

return M

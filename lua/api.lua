local config = require("nvim-prompter").config
local window = require("window")

local M = {

}

local function test(obj)
	vim.print(obj.stderr)
	local json = vim.json.decode(obj.stdout)
	vim.print(json.choices[1].message.content)
end

local function openrouterArgs(history)
	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
		messages = history,
	})

	return {
		"curl",
		"-fsSL",
		"https://openrouter.ai/api/v1/chat/completions",
	    "-H", "Content-Type: application/json",
		"-H", "Authorization: Bearer " .. config.api_key,
		"-d", json
		}
end

local apiDict = {
	openrouter = openrouterArgs,
}

function M.sendRequest(history)
	local provider = apiDict[config.provider]

	if provider then
		vim.system(provider(history), {silent = true}, test)
	end
end

return M

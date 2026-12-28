local config = require("config")
local window = require("window")

local M = {

}

local function openrouterArgs(history)
	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
--		stream = true,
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

local function handleResponse(obj)
--	print(obj.code)
--	print(obj.signal)
--	print(obj.stdout)
--	print(obj.stderr)

	if obj.code ~= 0 then
		return nil
	end

	local json = vim.json.decode(obj.stdout)

	local response = json.choices[1].message.content

	window.history.append(false, response)

	vim.schedule(window.displayHistory)
end

local apiDict = {
	openrouter = openrouterArgs,
}

function M.sendRequest(history)
	local provider = apiDict[config.provider]

	if provider then
		vim.system(provider(history), {silent = true}, handleResponse)
	end
end

return M

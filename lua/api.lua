local config = require("config")
local window = require("window")

local M = {

}

local function openrouterArgs(history)
	local json = vim.json.encode({
		model = "openrouter/" .. config.model,
--		stream = true,
		messages = history.messages,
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

	vim.schedule(window.refreshHistory)
end

local apiDict = {
	openrouter = openrouterArgs,
}

function M.sendRequest(prompt, history)
	local provider = apiDict[config.provider]

	if provider then
		-- remove highlight for some feedback
		local marks = vim.api.nvim_buf_get_extmarks(window.buffer, window.namespace, 0, -1, { details = true, })
		for i in ipairs(marks) do
			local mark = marks[i]
			local markId = mark[1]

			vim.api.nvim_buf_del_extmark(window.buffer, window.namespace, markId)
		end

		history.append(true, prompt)
		vim.system(provider(history), {silent = true}, handleResponse)
	end
end

return M

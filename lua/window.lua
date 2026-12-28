local history = require("history")

local buf = vim.api.nvim_create_buf(false, true)
vim.api.nvim_set_option_value("filetype", "markdown", {
	buf = buf,
})
vim.api.nvim_buf_set_name(buf, "Prompter")

local function splitString(str)
	if str == nil then
		return nil
	end

	local lines = {}

	for line in (str .. "\n"):gmatch("(.-)\n") do
		table.insert(lines, line)
	end

	return lines
end


local M = {
	config =  {
		anchor = "SE",
		vertical = true,
		width = 50,
	},

	buffer = buf,
	history = history.new()
}

-- str should be an array where each new element represents a new line.
-- a\nb\n == { "a", "b" }
function M.appendString(str)
	vim.api.nvim_buf_set_lines(M.buffer, -1, -1, false, str)
end

function M.clearBuffer()
	vim.api.nvim_buf_set_lines(M.buffer, 0, -1, false, {})
end

function M.openWindow()
	win = vim.api.nvim_open_win(M.buffer, false, M.config)
	vim.api.nvim_set_option_value("wrap", true, { win = win })
end

function M.displayHistory()
	M.clearBuffer()

	for i in ipairs(M.history.messages) do
		local entry = M.history.messages[i]
		local content = entry.content
		content = splitString(content)
		if content ~= nil then
			table.insert(content, 1, entry.role)
			M.appendString({role})
			M.appendString(content)
			M.appendString({" "})
		end


	end
end


return M

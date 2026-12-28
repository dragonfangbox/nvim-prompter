local history = require("history")

local buf = vim.api.nvim_create_buf(false, true)
vim.api.nvim_set_option_value("filetype", "markdown", {
	buf = buf,
})

local function splitString(str)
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
	history = history.new("TESTING")
}

-- str should be an array where each new element represents a new line.
-- a\nb\n == { "a", "b" }
function M.appendString(str)
	vim.api.nvim_buf_set_lines(M.buffer, 0, -1, false, str)
end

function M.openWindow()
	vim.api.nvim_open_win(M.buffer, false, M.config)
end

function M.displayHistory()
	for i in ipairs(M.history.messages) do
		local entry = M.history.messages[i]

		local content = entry.content
		content = splitString(content)

		table.insert(content, 1, entry.role)

		M.appendString({role})
		M.appendString(content)
	end
end


return M

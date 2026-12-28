local history = require("history")

local buf = vim.api.nvim_create_buf(false, true)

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

function M.writeHistory()

end


return M

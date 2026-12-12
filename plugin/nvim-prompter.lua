local buf = vim.api.nvim_create_buf(false, true)
local winConfig = {
	anchor = "SE",
	vertical = true,
	width = 50,
}

-- str should be an array where each new element represents a new line.
-- a\nb\n == { "a", "b" }
local function writeString(str)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, str)
end

local function createWindow()
	vim.api.nvim_open_win(buf, false, winConfig)
end

vim.print("hello")

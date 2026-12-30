local history = require("history")

local buf = vim.api.nvim_create_buf(false, false)
-- configure the buffer
vim.api.nvim_set_option_value("filetype", "markdown", {
	buf = buf,
})

vim.api.nvim_set_option_value("buftype", "acwrite", {
    buf = buf,
})

vim.api.nvim_set_option_value("bufhidden", "hide", {
    buf = buf,
})

vim.api.nvim_set_option_value("swapfile", false, {
    buf = buf,
})

vim.api.nvim_buf_set_name(buf, "Prompter")

local ns = vim.api.nvim_create_namespace("")

local function splitString(str)
	if str == nil then
		return nil
	elseif type(str) == "table" then
		return str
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
		style = "minimal",
	},

	window = -1,
	buffer = buf,
	namespace = ns,
	history = history.new(),
	cursor_pos = {0, 0},
}

function M.appendString(str)
	local newStr = splitString(str)
	vim.api.nvim_buf_set_lines(M.buffer, -1, -1, false, newStr)
end

function M.clearBuffer()
	vim.api.nvim_buf_set_lines(M.buffer, 0, -1, false, {})
end

function M.openWindow()
	win = vim.api.nvim_open_win(M.buffer, false, M.config)
	vim.api.nvim_set_option_value("wrap", true, { win = win })

	M.window = win
end

function M.refreshHistory()
	if vim.api.nvim_win_is_valid(M.window) then
		M.cursor_pos = vim.api.nvim_win_get_cursor(M.window)
	end

	M.clearBuffer()


	for i in ipairs(M.history.messages) do
		local entry = M.history.messages[i]

		if entry.content ~= nil then
			M.appendString(entry.role)
			M.appendString(entry.content)
			M.appendString("")
		end
	end

	if vim.api.nvim_win_is_valid(M.window) then
		vim.api.nvim_win_set_cursor(M.window, M.cursor_pos)
	end

	M.appendString("user")
	-- blank line for the extmark to be positioned at
	M.appendString("")

	M.setPromptHighlight()
end

function M.setPromptHighlight()
	vim.api.nvim_buf_clear_namespace(M.buffer, M.namespace, 0, -1)

	local lineCount = vim.api.nvim_buf_line_count(M.buffer)

	local mark = vim.api.nvim_buf_set_extmark(
		M.buffer,
		M.namespace,
		lineCount - 1,
		0,
		{
			end_right_gravity = true,
			right_gravity = false,
			end_row = lineCount - 1,
			end_col = #vim.api.nvim_buf_get_lines(M.buffer, -2, -1, true)[1],
			hl_group = "IncSearch",
		})
end

function M.getPrompt()
	local marks = vim.api.nvim_buf_get_extmarks(M.buffer, M.namespace, 0, -1, { details = true, })

	for i in ipairs(marks) do
		local mark = marks[i]

		local row = mark[2]
		local col = mark[3]
		local details = mark[4]

		if details.end_row and details.end_col and details.end_row >= row and details.end_col >= col then
			local prompt = vim.api.nvim_buf_get_text(
				M.buffer,
				row,
				col,
				details.end_row,
				details.end_col,
				{})

			return table.concat(prompt, "\n")
		end

		return nil
	end
end

return M

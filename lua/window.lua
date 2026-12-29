local history = require("history")

local buf = vim.api.nvim_create_buf(false, true)
vim.api.nvim_set_option_value("filetype", "markdown", {
	buf = buf,
})
vim.api.nvim_buf_set_name(buf, "Prompter")

local ns = vim.api.nvim_create_namespace("prompt")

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
		style = "minimal",
	},

	buffer = buf,
	namespace = ns,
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
		local content = splitString(entry.content)

		if content ~= nil then
			table.insert(content, 1, entry.role)
			M.appendString({role})
			M.appendString(content)
			M.appendString({" "})
		end
	end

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
			strict = true,
			end_right_gravity = true,
			right_gravity = false,
			end_row = lineCount - 1,
			end_col = #vim.api.nvim_buf_get_lines(M.buffer, -2, -1, true)[1],
			hl_group = "IncSearch",
		})
end

function M.getPrompt()
	local marks = vim.api.nvim_buf_get_extmarks(M.buffer, M.namespace, 0, -1, { details = true, })

	for _, mark in pairs(marks) do
		local _, row, col, details = unpack(mark)
		
		if details.end_row and details.end_col then
			local prompt = vim.api.nvim_buf_get_text(
				M.buffer, 
				row, 
				col, 
				details.end_row, 
				details.end_col, 
				{})

			return prompt
		end
	end
end

return M

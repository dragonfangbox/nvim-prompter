local M = {
	config = {}
}

local default = {
	provider = "openrouter",
	api_key = "",
	model = "free",
	systemPrompt = "",
}

function M.setup(opts)
	local opts = opts or {}

	M.config = vim.tbl_deep_extend('force', default, opts)
end

return M

local config = require("config")

local M = {}

local default = {
	provider = "openrouter",
	api_key = "",
	model = "free",
	system_prompt = "",
	stream = false,
}

function M.setup(opts)
	local opts = opts or {}

	options = vim.tbl_deep_extend('force', default, opts)

	config.setup(options)
end

return M

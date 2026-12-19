
local M = {
	configFile = nil,
	config = {
		provider = "",
		api_key = "",
		test = "",
	}
}

local function openConfig(access)
	if M.configFile == nil then
		M.configFile = io.open("config", access)
	end

	return M.configFile
end

local function closeConfig()
	if M.configFile ~= nil then
		io.close(M.configFile)
		M.configFile = nil
	end
end

function M.checkForConfig()
	local config = openConfig("r")
	if config == nil then
		return false
	end

	closeConfig()

	return true
end

function M.createConfig()
	local config = openConfig("w")

	if not M.checkForConfig() then
		config:write("")
	end

	closeConfig()
end

function M.parseConfig()
	local config = openConfig("r")

	for line in config:lines() do
		for k, _ in pairs(M.config) do
			if M.config[k] == "" then
				if string.match(line, k) then
					M.config[k] = line:match("=%s*(.*)")
				end
			end
		end
	end

	closeConfig()
end

function M.addEntry(key, value)
	local config = openConfig("w")

	config:seek("end")
	config:write(key .. "=" .. value)

	closeConfig()
end

return M

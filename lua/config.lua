
local M = {
	configFile = nil,
	config = {
		provider = "",
		api_key = "",
	}
}

local function openConfig(access)
	M.configFile = io.open("config", access)
	return M.configFile
end

local function closeConfig()
	if M.configFile ~= nil then
		io.close(M.configFile)
		M.configFile = nil
	end
end

function M.checkForConfig()
	local config = openConfig("w")
	if config == nil then
		return false
	end

	closeConfig()

	return true
end

function M.createConfig()
	local config = assert(openConfig("w"), "Config is NIL")

	if not M.checkForConfig() then
		config:write("")
	end

	closeConfig()
end

function M.parseConfig()
	local config = assert(openConfig("r"), "Config is NIL")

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
	local config = assert(openConfig("a"), "Config is NIL")

	config:seek("end")
	config:write(key .. "=" .. value)

	closeConfig()
end

return M

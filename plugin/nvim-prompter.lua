local window = require "window"
local api = require "api"
local config = require "config"

config.parseConfig()
vim.print(config.config)

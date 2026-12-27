local wezterm = require("wezterm")
local config = wezterm.config_builder()
require("lua.style").apply(config)
require("lua.remap").apply(config)


return config

local wezterm = require("wezterm")
local act = wezterm.action
local remap = {}



local keys = {
    { key = "1", mods = "ALT", action = act.ActivateTab(0) },
    { key = "2", mods = "ALT", action = act.ActivateTab(1) },
    { key = "3", mods = "ALT", action = act.ActivateTab(2) },
    { key = "4", mods = "ALT", action = act.ActivateTab(3) },
    { key = "5", mods = "ALT", action = act.ActivateTab(4) },

    { key = "t", mods = "ALT", action = act.SpawnTab("CurrentPaneDomain"), },
    { key = "c", mods = "ALT", action = act.CloseCurrentTab({ confirm = true }), },
}

function remap.apply(config)
    config.disable_default_key_bindings = true
    config.keys = keys
end

return remap

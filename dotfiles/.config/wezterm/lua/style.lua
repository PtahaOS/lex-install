local wezterm = require("wezterm")
local style = {}

wezterm.on("update-right-status", function(window, _)
	window:set_right_status("right")
end)

local function tab_title(tab_info)
	local title = tab_info.tab_title
	-- if the tab title is explicitly set, take that
	if title and #title > 0 then
		return title
	end
	-- Otherwise, use the title from the active pane
	-- in that tab
	return tab_info.active_pane.title
end

wezterm.on("format-tab-title", function(tab, _, _, _, _, max_width)
	local title = tab_title(tab)
	if tab.is_active then
		return {
			{ Text = wezterm.truncate_right(" " .. (title.tab_index + 1) .. ":" .. title .. " ", max_width) },
		}
	else
		return {
			{ Text = wezterm.truncate_right(" " .. (title.tab_index + 1) .. ":" .. title .. " ", max_width) },
		}
	end
end)

function style.apply(config)
	-- Padding
	config.window_padding = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	}
	-- Theme
	config.color_scheme = "Catppuccin Mocha"

	-- Fonts
	config.font = wezterm.font_with_fallback({
		"JetBrainsMono Nerd Font",
		"Symbols Nerd Font Mono",
		"Noto Color Emoji",
	})
	config.font_size = 20

	-- Background
	config.window_background_opacity = 1
	config.window_background_image = ""

	-- Tab bar
	config.use_fancy_tab_bar = false
	config.hide_tab_bar_if_only_one_tab = true
	config.show_close_tab_button_in_tabs = false
	config.show_new_tab_button_in_tab_bar = false
	config.show_tab_index_in_tab_bar = true
	config.tab_bar_at_bottom = true
	config.switch_to_last_active_tab_when_closing_tab = true
end

return style

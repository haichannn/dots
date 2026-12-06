local wezterm = require("wezterm")

local config = wezterm.config_builder()

-- General
-- config.color_scheme = "Catppuccin Mocha"
config.line_height = 1.3
config.font_size = 13
config.font = wezterm.font("JetBrainsMono Nerd Font", { weight = "Regular" })
config.window_background_opacity = 0.9
-- Tab bar
config.enable_tab_bar = false

config.colors = {
	cursor_bg = "#7aa2f7",
	cursor_border = "#7aa2f7",
}

-- Dark mode & Light mode apperance

local function get_appearance()
 if wezterm.gui then
 		return wezterm.gui.get_appearance()
 	end

 	return "Dark"
end
local function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return "Catppuccin Mocha"
	else
		return "Catppuccin Latte"
	end
end


config.color_scheme = scheme_for_appearance(get_appearance())


return config

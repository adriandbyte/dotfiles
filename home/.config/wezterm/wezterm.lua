local wezterm = require("wezterm")
local act = wezterm.action
local theme = require("colors.solarized-dark-vivid")

local config = wezterm.config_builder()

config.keys = {
	{
		key = "f",
		mods = "CTRL",
		action = act.ToggleFullScreen,
	},
	-- Cmd+/ -> send the raw Ctrl+/ byte (0x1f, "US") so Neovim's <C-_>
	-- mapping toggles comments. SendKey re-encodes the key and does not
	-- reliably emit this byte for '/', so send it explicitly.
	{
		key = "/",
		mods = "CMD",
		action = act.SendString("\x1f"),
	},
}

config.color_schemes = {
	["Solarized Dark - Vivid"] = theme.scheme,
}
config.color_scheme = "Solarized Dark - Vivid"

-- La fuente de craftzdog: PlemolJP Console NF ya trae los glifos Nerd Font.
local FONT = "PlemolJP Console NF"

config.font = wezterm.font(FONT, { weight = "Regular" })
config.font_rules = {
	{
		intensity = "Bold",
		font = wezterm.font(FONT, { weight = "Bold" }),
	},
}
-- Ligaduras (-> => != <=). Si molestan, cambiar a
-- { "calt=0", "clig=0", "liga=0" }.
config.harfbuzz_features = { "calt=1", "clig=1", "liga=1" }
config.font_size = 14.0
config.line_height = 1.1
config.freetype_load_target = "Light"
config.freetype_render_target = "HorizontalLcd"

-- Igual que el Ghostty de craftzdog: opacidad 0.8 y blur 20.
config.window_background_opacity = 0.8
config.macos_window_background_blur = 20
-- INTEGRATED_BUTTONS dibuja los semáforos DENTRO de la tab bar. Si la ocultamos
-- con un solo tab, los botones quedan encima del título y se empalman.
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = true
config.tab_max_width = 32
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.window_frame = {
	font = wezterm.font(FONT, { weight = "Regular" }),
	font_size = 12.0,
	active_titlebar_bg = theme.palette.bg_alt,
	inactive_titlebar_bg = theme.palette.bg_alt,
}
config.window_padding = {
	left = 10,
	right = 10,
	top = 6,
	bottom = 4,
}
config.inactive_pane_hsb = {
	saturation = 0.9,
	brightness = 0.7,
}
config.initial_cols = 170
config.initial_rows = 55

return config

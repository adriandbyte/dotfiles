-- Solarized Osaka
-- Port of craftzdog's (devaslife) solarized-osaka.nvim palette:
-- Solarized Dark accents over a deeper, bluer Osaka background.

local palette = {
	base04 = "#000e14", -- osaka: deeper than base03, used for the darkest chrome
	base03 = "#001419", -- background
	base02 = "#002b36", -- background highlights / inactive panes
	base01 = "#073642", -- selection, split lines
	base00 = "#586e75", -- comments, secondary content
	base0 = "#657b83",
	base1 = "#839496", -- default foreground
	base2 = "#93a1a1",
	base3 = "#eee8d5",
	base4 = "#fdf6e3", -- brightest foreground

	yellow = "#b58900",
	orange = "#cb4b16",
	red = "#dc322f",
	magenta = "#d33682",
	violet = "#6c71c4",
	blue = "#268bd2",
	cyan = "#2aa198",
	green = "#859900",
}

local scheme = {
	foreground = palette.base1,
	background = palette.base03,

	cursor_bg = palette.base1,
	cursor_fg = palette.base03,
	cursor_border = palette.base1,

	selection_bg = palette.base01,
	selection_fg = palette.base4,

	scrollbar_thumb = palette.base02,
	split = palette.base01,

	-- normal
	ansi = {
		palette.base02, -- black
		palette.red,
		palette.green,
		palette.yellow,
		palette.blue,
		palette.magenta,
		palette.cyan,
		palette.base2, -- white
	},

	-- bright: Solarized reuses the base tones for the bright slots
	brights = {
		palette.base01, -- bright black
		palette.orange,
		palette.base00,
		palette.base0,
		palette.base1,
		palette.violet,
		palette.base2,
		palette.base4, -- bright white
	},

	compose_cursor = palette.orange,
	copy_mode_active_highlight_bg = { Color = palette.blue },
	copy_mode_active_highlight_fg = { Color = palette.base03 },
	copy_mode_inactive_highlight_bg = { Color = palette.base01 },
	copy_mode_inactive_highlight_fg = { Color = palette.base2 },

	quick_select_label_bg = { Color = palette.magenta },
	quick_select_label_fg = { Color = palette.base4 },
	quick_select_match_bg = { Color = palette.yellow },
	quick_select_match_fg = { Color = palette.base03 },

	tab_bar = {
		background = palette.base04,
		active_tab = {
			bg_color = palette.base03,
			fg_color = palette.base2,
		},
		inactive_tab = {
			bg_color = palette.base04,
			fg_color = palette.base00,
		},
		inactive_tab_hover = {
			bg_color = palette.base02,
			fg_color = palette.base1,
			italic = true,
		},
		new_tab = {
			bg_color = palette.base04,
			fg_color = palette.base00,
		},
		new_tab_hover = {
			bg_color = palette.base02,
			fg_color = palette.base1,
		},
		inactive_tab_edge = palette.base01,
	},
}

return { palette = palette, scheme = scheme }

-- Solarized Dark - Vivid
-- Same palette as craftzdog's Ghostty theme (ghostty/themes/Solarized Dark - Vivid),
-- which matches solarized-osaka.nvim's `vivid` style.

local palette = {
	bg = "#031219",
	bg_alt = "#002831",
	fg = "#91a8aa",
	fg_bright = "#9fb2b2",
	muted = "#6e8b95",
	yellow = "#d49a0a",
	blue = "#529ef9",
}

local scheme = {
	foreground = palette.fg,
	background = palette.bg,

	cursor_bg = palette.fg,
	cursor_fg = "#002831",
	cursor_border = palette.fg,

	selection_bg = palette.bg_alt,
	selection_fg = palette.fg_bright,

	scrollbar_thumb = palette.bg_alt,
	split = palette.muted,

	ansi = { "#002831", "#f86265", "#94b109", "#d49a0a", "#529ef9", "#f8579a", "#32b9aa", "#f0ebdc" },
	brights = { "#6e8b95", "#fb5c41", "#6e8b95", "#7895a0", "#91a8aa", "#8987d3", "#9fb2b2", "#fdf7e7" },

	tab_bar = {
		background = palette.bg_alt,
		active_tab = { bg_color = palette.bg, fg_color = palette.yellow },
		inactive_tab = { bg_color = palette.bg_alt, fg_color = palette.muted },
		inactive_tab_hover = { bg_color = palette.bg, fg_color = palette.fg },
		new_tab = { bg_color = palette.bg_alt, fg_color = palette.muted },
		new_tab_hover = { bg_color = palette.bg, fg_color = palette.blue },
	},
}

return { palette = palette, scheme = scheme }

-- Vesper
-- Port of Rauno Freiberg's Vesper (VS Code) to a WezTerm scheme.
--
-- Los valores salen de datsfilipe/vesper.nvim (lua/vesper/colors.lua), que es
-- el port de referencia. Los que ahi se definen con mix(fg, bg, alpha) quedan
-- resueltos aca, porque WezTerm necesita literales:
--
--   fg      = mix("#FFFFFF", "#000000", 0.80) -> #CCCCCC
--   green   = mix("#99FFE4", "#000000", 0.85) -> #82D9C2
--   comment = mix("#8b8b8b", "#000000", 0.90) -> #7D7D7D
--
-- Vesper es casi monocromo: negro con acentos calidos. No tiene azul ni
-- magenta propios, asi que esas ranuras ANSI las cubren el slate (#65737E) y
-- el durazno (#FFCFA8) en vez de inventar colores que romperian el conjunto.

local palette = {
	bg = "#101010", -- fondo
	bg_dark = "#161616", -- chrome mas oscuro (tab bar)
	bg_darker = "#232323", -- negro ANSI
	bg_float = "#282828", -- flotantes, scrollbar
	bg_option = "#343434", -- seleccion

	fg = "#CCCCCC", -- primer plano por defecto
	fg_alt = "#FEFEFE",
	white = "#FFFFFF",
	gray = "#A0A0A0",
	comment = "#7D7D7D",
	disabled = "#505050",
	slate = "#65737E", -- simbolos, bordes; hace de "azul"

	orange = "#FFC799", -- el acento de Vesper
	peach = "#FFCFA8",
	peach_light = "#FFD9BC",
	red = "#FF8080",
	red_light = "#FF9C9C",
	mint = "#82D9C2",
	mint_light = "#99FFE4",
}

local scheme = {
	foreground = palette.fg,
	background = palette.bg,

	cursor_bg = palette.orange,
	cursor_fg = palette.bg,
	cursor_border = palette.orange,

	selection_bg = palette.bg_option,
	selection_fg = palette.white,

	scrollbar_thumb = palette.bg_float,
	split = palette.disabled,

	ansi = {
		palette.bg_darker, -- black
		palette.red,
		palette.mint,
		palette.orange, -- yellow: el naranja de Vesper vive aca
		palette.slate, -- blue: Vesper no tiene azul, el slate ocupa el lugar
		palette.peach, -- magenta
		palette.mint_light, -- cyan
		palette.gray, -- white
	},

	brights = {
		palette.disabled, -- bright black
		palette.red_light,
		palette.mint_light,
		palette.peach,
		"#7D8B96", -- slate mas claro
		palette.peach_light,
		"#B8FFEF",
		palette.white, -- bright white
	},

	compose_cursor = palette.orange,
	copy_mode_active_highlight_bg = { Color = palette.orange },
	copy_mode_active_highlight_fg = { Color = palette.bg },
	copy_mode_inactive_highlight_bg = { Color = palette.bg_float },
	copy_mode_inactive_highlight_fg = { Color = palette.gray },

	quick_select_label_bg = { Color = palette.orange },
	quick_select_label_fg = { Color = palette.bg },
	quick_select_match_bg = { Color = palette.mint },
	quick_select_match_fg = { Color = palette.bg },

	tab_bar = {
		background = palette.bg_dark,
		active_tab = {
			bg_color = palette.bg,
			fg_color = palette.orange,
		},
		inactive_tab = {
			bg_color = palette.bg_dark,
			fg_color = palette.comment,
		},
		inactive_tab_hover = {
			bg_color = palette.bg_darker,
			fg_color = palette.fg,
		},
		new_tab = {
			bg_color = palette.bg_dark,
			fg_color = palette.comment,
		},
		new_tab_hover = {
			bg_color = palette.bg_darker,
			fg_color = palette.orange,
		},
		inactive_tab_edge = palette.bg_darker,
	},
}

return { palette = palette, scheme = scheme }

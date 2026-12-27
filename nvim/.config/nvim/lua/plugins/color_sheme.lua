return {
	{
		"ellisonleao/gruvbox.nvim",
		lazy = false,
		name = "gruvbox",
		priority = 1000,
		opts = {
			terminal_color = true,
			-- transparent_mode = true,
			underline = true,
			undercurl = true,
			contrast = "hard",
			bold = true,
			italic = {
				strings = false,
				emphasis = true,
				comments = false,
				operators = false,
				folds = false,
			},
			overrides = {
				LspReferenceRead = { bg = "#504945" },
			},
			inverse = true,
		},
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			compile = true,
			commentStyle = { italic = false },
			keywordStyle = { italic = false },
			colors = {
				theme = {
					all = {
						ui = {
							bg_gutter = "none",
						},
					},
				},
			},
			overrides = function(colors)
				local theme = colors.theme
				-- local palette = colors.palette
				local makeDiagnosticColor = function(color)
					local c = require("kanagawa.lib.color")
					return { fg = color, bg = c(color):blend(theme.ui.bg, 0.95):to_hex() }
				end
				return {
					-- diagnostic background
					DiagnosticVirtualTextHint = makeDiagnosticColor(theme.diag.hint),
					DiagnosticVirtualTextInfo = makeDiagnosticColor(theme.diag.info),
					DiagnosticVirtualTextWarn = makeDiagnosticColor(theme.diag.warning),
					DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),
					-- popup menu
					Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 }, -- add `blend = vim.o.pumblend` to enable transparency
					PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
					PmenuSbar = { bg = theme.ui.bg_m1 },
					PmenuThumb = { bg = theme.ui.bg_p2 },

					-- NormalFloat = { bg = palette.sumiInk4 },
					-- ColorColumn = { bg = palette.sumiInk4 },
					-- NormalFloat = { bg = "none" },
					-- FloatBorder = { bg = "none" },
					-- FloatTitle = { bg = "none" },
				}
			end,
		},
	},
	{ "EdenEast/nightfox.nvim" }, -- lazy
	-- example lazy.nvim install setup
	{
		"slugbyte/lackluster.nvim",
		lazy = false,
		priority = 1000,
		init = function()
			-- vim.cmd.colorscheme("lackluster")
			-- vim.cmd.colorscheme("lackluster-hack") -- my favorite
			-- vim.cmd.colorscheme("lackluster-mint")
		end,
	},
}

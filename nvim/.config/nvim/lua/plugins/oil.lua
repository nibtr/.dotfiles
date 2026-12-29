local DETAIL_COLUMNS = { "icon", "permissions", "size", "mtime" }
local SIMPLE_COLUMNS = { "icon" }
local ALWAYS_HIDDEN = { [".git"] = true, [".DS_Store"] = true }

-- Winbar text: the directory shown by the current oil window
function _G.get_oil_winbar()
	local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
	local dir = require("oil").get_current_dir(bufnr)
	return dir and vim.fn.fnamemodify(dir, ":~") or vim.api.nvim_buf_get_name(bufnr)
end

return {
	"stevearc/oil.nvim",
	-- Not lazy: it must be loaded to replace netrw when opening a directory
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	---@module 'oil'
	---@type oil.SetupOpts
	opts = function()
		local is_detailed = false
		return {
			default_file_explorer = true,
			columns = SIMPLE_COLUMNS,
			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,
			-- Reload when files change outside oil (git, builds, other tools)
			watch_for_changes = true,
			-- Keep the cursor on the file name so motions never land in the icon
			constrain_cursor = "name",
			-- Let the LSP update imports when files are renamed or moved
			lsp_file_methods = { autosave_changes = "unmodified" },
			win_options = {
				cursorline = true,
				winbar = "%!v:lua.get_oil_winbar()",
			},
			view_options = {
				show_hidden = true,
				is_always_hidden = function(name)
					return ALWAYS_HIDDEN[name] == true
				end,
				-- Dirs first, then names; "file2" before "file10", case ignored
				natural_order = true,
				case_insensitive = true,
				sort = { { "type", "asc" }, { "name", "asc" } },
			},
			float = {
				padding = 4,
				max_width = 0.7,
				max_height = 0.8,
				border = "rounded",
				preview_split = "right",
			},
			preview_win = { update_on_cursor_moved = true },
			keymaps = {
				["q"] = "actions.close",
				["<C-n>"] = "actions.close", -- same key opens and closes
				["<BS>"] = "actions.parent",
				["<C-s>"] = { "actions.select", opts = { vertical = true }, desc = "Open in vertical split" },
				["<C-x>"] = { "actions.select", opts = { horizontal = true }, desc = "Open in horizontal split" },
				["<C-p>"] = "actions.preview",
				-- <C-h>/<C-l> stay free for tmux/window navigation
				["<C-h>"] = false,
				["<C-l>"] = false,
				["gr"] = "actions.refresh",
				["gy"] = { "actions.copy_entry_path", desc = "Copy path of entry" },
				["gd"] = {
					desc = "Toggle detail columns",
					callback = function()
						is_detailed = not is_detailed
						require("oil").set_columns(is_detailed and DETAIL_COLUMNS or SIMPLE_COLUMNS)
					end,
				},
			},
		}
	end,
	keys = {
		{ "-", "<cmd>Oil<CR>", desc = "Open parent directory" },
		{ "<C-n>", "<cmd>Oil --float<CR>", desc = "File explorer (float)" },
	},
}

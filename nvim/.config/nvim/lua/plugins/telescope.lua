return {
	"nvim-telescope/telescope.nvim",
	event = "VeryLazy",
	cmd = "Telescope",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope-ui-select.nvim",
		{
			-- If encountering errors, see telescope-fzf-native README for installation instructions
			"nvim-telescope/telescope-fzf-native.nvim",
			-- `build` is used to run some command when the plugin is installed/updated.
			-- This is only run then, not every time Neovim starts up.
			build = "make",
			-- `cond` is a condition used to determine whether this plugin should be
			-- installed and loaded.
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
	},
	config = function()
		-- ignore binary files
		-- local previewers = require('telescope.previewers')
		-- local Job = require('plenary.job')
		-- local new_maker = function(filepath, bufnr, opts)
		--   filepath = vim.fn.expand(filepath)
		--   Job:new({
		--     command = 'file',
		--     args = { '--mime-type', '-b', filepath },
		--     on_exit = function(j)
		--       local mime_type = vim.split(j:result()[1], '/')[1]
		--       if mime_type == 'text' then
		--         previewers.buffer_previewer_maker(filepath, bufnr, opts)
		--       else
		--         -- maybe we want to write something to the buffer here
		--         vim.schedule(function()
		--           vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'BINARY' })
		--         end)
		--       end
		--     end,
		--   }):sync()
		-- end
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		local action_layout = require("telescope.actions.layout")
		local builtin = require("telescope.builtin")
		local themes = require("telescope.themes")

		local git_dir = { "^%.git/", "/%.git/" }

		telescope.setup({
			defaults = {
				-- buffer_previewer_maker = new_maker,
				layout_strategy = "horizontal",
				layout_config = {
					horizontal = {
						preview_width = 0.55,
						prompt_position = "top",
					},
				},
				sorting_strategy = "ascending",
				file_ignore_patterns = vim.list_extend({
					"node_modules/",
					"yarn%.lock$",
					"%.sl/",
					"_build/",
					"%.next/",
				}, git_dir),
				path_display = { "filename_first" },
				-- wrap_results = true,
				mappings = {
					n = {
						["<M-p>"] = action_layout.toggle_preview,
					},
					i = {
						["<M-p>"] = action_layout.toggle_preview,
						["<C-j>"] = actions.move_selection_next,
						["<C-k>"] = actions.move_selection_previous,
					},
				},
			},
			pickers = {
				find_files = { hidden = true },
				live_grep = { additional_args = { "--hidden" } },
				grep_string = { additional_args = { "--hidden" } },
				colorscheme = { enable_preview = true },
				buffers = {
					sort_mru = true,
					ignore_current_buffer = true,
					mappings = {
						i = { ["<C-d>"] = actions.delete_buffer },
						n = { ["dd"] = actions.delete_buffer },
					},
				},
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
				["ui-select"] = { themes.get_dropdown() },
			},
		})

		pcall(telescope.load_extension, "fzf")
		pcall(telescope.load_extension, "ui-select")

		local map = function(keys, func, desc, mode)
			vim.keymap.set(mode or "n", keys, func, { desc = desc })
		end

		-- Find
		map("<leader><leader>", builtin.buffers, "Switch buffer")
		map("<leader>fb", builtin.buffers, "[F]ind [B]uffers")
		map("<leader>fB", builtin.builtin, "[F]ind [B]uiltin")
		map("<leader>fc", builtin.commands, "[F]ind [C]ommands")
		map("<leader>fh", builtin.help_tags, "[F]ind [H]elp")
		map("<leader>fk", builtin.keymaps, "[F]ind [K]eymaps")
		map("<leader>ff", builtin.find_files, "[F]ind [F]iles")
		map("<leader>fs", builtin.lsp_document_symbols, "[F]ind [S]ymbol")
		map("<leader>fS", builtin.lsp_dynamic_workspace_symbols, "[F]ind workspace [S]ymbol")
		map("<leader>fw", builtin.grep_string, "[F]ind [W]ord or selection", { "n", "x" })
		map("<leader>fg", builtin.live_grep, "[F]ind by [G]rep")
		map("<leader>fd", builtin.diagnostics, "[F]ind [D]iagnostics")
		map("<leader>fr", builtin.resume, "[F]ind [R]esume")
		map("<leader>f.", builtin.oldfiles, "[F]ind recent files")

		map("<leader>fa", function()
			builtin.find_files({ no_ignore = true, file_ignore_patterns = git_dir })
		end, "[F]ind [A]ll")

		-- find plugin packages
		map("<leader>fA", function()
			builtin.find_files({ cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy") })
		end, "[F]ind plugin files")

		map("<leader>fn", function()
			builtin.find_files({ cwd = vim.fn.stdpath("config") })
		end, "[F]ind [N]eovim files")

		map("<leader>/", function()
			builtin.current_buffer_fuzzy_find(themes.get_dropdown({ previewer = false }))
		end, "Search in current buffer")

		-- fuzzy find in open files
		map("<leader>f/", function()
			builtin.live_grep({ grep_open_files = true, prompt_title = "Grep Open Files" })
		end, "[F]ind in open files")

		-- Git
		map("<leader>gf", builtin.git_files, "[G]it [F]iles")
		map("<leader>gb", builtin.git_bcommits, "[G]it [B]uffer commits")
		map("<leader>gc", builtin.git_commits, "[G]it [C]ommits")
		map("<leader>gs", builtin.git_status, "[G]it [S]tatus")

		-- Theme
		map("<leader>th", builtin.colorscheme, "[TH]eme switcher")
	end,
}

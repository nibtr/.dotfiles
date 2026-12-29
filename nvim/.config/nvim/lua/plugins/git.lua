-- Pick a branch with Telescope, then open it in Diffview
local function diff_branch(suffix)
	return function()
		local actions = require("telescope.actions")
		local action_state = require("telescope.actions.state")

		require("telescope.builtin").git_branches({
			prompt_title = "Diff against",
			attach_mappings = function(prompt_bufnr)
				-- Replace the default Enter action, which checks out the branch
				actions.select_default:replace(function()
					local entry = action_state.get_selected_entry()
					actions.close(prompt_bufnr)
					if entry then
						vim.cmd({ cmd = "DiffviewOpen", args = { entry.value .. suffix } })
					end
				end)
				return true
			end,
		})
	end
end

return {
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")

				local function map(mode, l, r, opts)
					opts = opts or {}
					opts.buffer = bufnr
					vim.keymap.set(mode, l, r, opts)
				end

				-- Navigation
				map("n", "]c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gitsigns.nav_hunk("next")
					end
				end, { desc = "Jump to next git [c]hange" })

				map("n", "[c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gitsigns.nav_hunk("prev")
					end
				end, { desc = "Jump to previous git [c]hange" })

				-- Actions
				-- visual mode
				map("v", "<leader>hs", function()
					gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "stage git hunk" })
				map("v", "<leader>hr", function()
					gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { desc = "reset git hunk" })

				-- normal mode
				map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "git [s]tage hunk" })
				map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "git [r]eset hunk" })
				map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "git [S]tage buffer" })
				-- map('n', '<leader>hu', gitsigns.undo_stage_hunk, { desc = 'git [u]ndo stage hunk' })
				map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "git [R]eset buffer" })
				map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "git [p]review hunk" })
				map("n", "<leader>hb", gitsigns.blame_line, { desc = "git [b]lame line" })
				map("n", "<leader>hd", gitsigns.diffthis, { desc = "git [d]iff against index" })

				map("n", "<leader>hD", function()
					gitsigns.diffthis("@")
				end, { desc = "git [D]iff against last commit" })

				-- Toggles
				map("n", "<leader>tb", gitsigns.toggle_current_line_blame, { desc = "[T]oggle git show [b]lame line" })
				map("n", "<leader>tp", gitsigns.preview_hunk_inline, { desc = "[T]oggle git [p]review hunk inline" })
			end,
		},
	},
	{
		"sindrets/diffview.nvim",
		dependencies = { "nvim-telescope/telescope.nvim" },
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewRefresh" },
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "[G]it [d]iffview open" },
			{ "<leader>gD", "<cmd>DiffviewOpen HEAD~1<cr>", desc = "[G]it [D]iff since previous commit" },
			{ "<leader>gr", diff_branch(""), desc = "[G]it diff against branch [r]ef" },
			{ "<leader>gR", diff_branch("...HEAD"), desc = "[G]it changes since branching from [R]ef" },
			{ "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "[G]it diffview [q]uit" },
			{ "<leader>gu", "<cmd>DiffviewRefresh<cr>", desc = "[G]it diffview [u]pdate (refresh)" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "[G]it file [h]istory" },
			{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "[G]it repo [H]istory" },
			{ "<leader>gh", ":DiffviewFileHistory<cr>", mode = "v", desc = "[G]it [h]istory of selection" },
		},
		opts = function()
			local actions = require("diffview.actions")
			return {
				keymaps = {
					view = {
						{ "n", "-", actions.toggle_stage_entry, { desc = "Stage / unstage this file" } },
					},
				},
			}
		end,
	},
}

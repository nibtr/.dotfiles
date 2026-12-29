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
				enhanced_diff_hl = true,
				keymaps = {
					view = {
						{ "n", "-", actions.toggle_stage_entry, { desc = "Stage / unstage this file" } },
					},
				},
			}
		end,
	},
}

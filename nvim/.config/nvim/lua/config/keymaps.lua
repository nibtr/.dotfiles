-- reload config: restarts nvim and restores the session
vim.keymap.set("n", "<leader><S-r>", "<cmd>restart<CR>", { desc = "[R]estart nvim" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv") -- move line up
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv") -- move line down
vim.keymap.set("n", "<C-d>", "<C-d>zz") -- cursor always middle when scroll down
vim.keymap.set("n", "<C-u>", "<C-u>zz") -- cursor always middle when scroll up
-- vim.keymap.set('n', '<leader>e', vim.cmd.Ex)
vim.keymap.set("n", "<leader>e", "<cmd>:25Lex<CR>") -- open explorer

-- greatest remap ever
vim.keymap.set("x", "<leader>p", '"_dP')

-- next greatest remap ever
-- copy to system clipboard
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')

vim.keymap.set("n", "<leader>d", '"_d', { desc = "[D]elete without yanking" })
vim.keymap.set("v", "<leader>d", '"_d', { desc = "[D]elete without yanking" })

-- map Ctrl-C to Esc
-- (not in cmdline mode: a mapped <Esc> there runs the command instead of cancelling)
vim.keymap.set("n", "<C-c>", "<Esc>")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("v", "<C-c>", "<Esc>")
vim.keymap.set("s", "<C-c>", "<Esc>")
vim.keymap.set("x", "<C-c>", "<Esc>")
vim.keymap.set("o", "<C-c>", "<Esc>")
vim.keymap.set("l", "<C-c>", "<Esc>")

-- neotree
vim.keymap.set("n", "<C-n>", "<cmd>Neotree toggle<CR>")

-- make missing : less annoying
vim.keymap.set("n", ";", ":")

-- always center search results
vim.keymap.set("n", "n", "nzzzv", { silent = true })
vim.keymap.set("n", "N", "Nzzzv", { silent = true })
vim.keymap.set("n", "*", "*zz", { silent = true })
vim.keymap.set("n", "#", "#zz", { silent = true })
vim.keymap.set("n", "g*", "g*zz", { silent = true })

-- "very magic" (less escaping needed) regexes by default
vim.keymap.set("n", "?", "?\\v")
vim.keymap.set("n", "/", "/\\v")
vim.keymap.set("c", "%s/", "%s/\\v")

-- remap buffers
vim.keymap.set("n", "]b", "<cmd>bnext<CR>") -- next buffer
vim.keymap.set("n", "[b", "<cmd>bprevious<CR>") -- previous buffer
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>") -- delete buffer

-- resize buffer
vim.keymap.set("n", "<C-S-Left>", "<cmd>vertical resize +3<CR>")
vim.keymap.set("n", "<C-S-Right>", "<cmd>vertical resize -3<CR>")

-- execution
vim.keymap.set("n", "<leader>x", "<cmd>.lua<CR>", { desc = "Execute the current line" })
vim.keymap.set("n", "<leader><leader>x", "<cmd>source %<CR>", { desc = "Execute the current file" })

-- show diagnostic floating
vim.keymap.set("n", "J", function()
	vim.diagnostic.open_float({ border = "single" })
end, { desc = "Show diagnostic" })

-- Copy absolute path
vim.keymap.set("n", "<leader>pa", function()
	vim.fn.setreg("+", vim.fn.expand("%:p"))
	print("Copied absolute path: " .. vim.fn.expand("%:p"))
end, { desc = "Copy absolute file path" })

-- Copy relative path
vim.keymap.set("n", "<leader>pr", function()
	vim.fn.setreg("+", vim.fn.expand("%:."))
	print("Copied relative path: " .. vim.fn.expand("%:."))
end, { desc = "Copy relative file path" })

-- Copy filename
vim.keymap.set("n", "<leader>pf", function()
	vim.fn.setreg("+", vim.fn.expand("%:t"))
	print("Copied filename: " .. vim.fn.expand("%:t"))
end, { desc = "Copy filename" })

-- Esc: clear multicursors if any, otherwise clear search highlight
vim.keymap.set("n", "<Esc>", function()
	local ns = vim.api.nvim_create_namespace("nvim.multicursor")
	local marks = vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 })
	if #marks > 0 then
		vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
		vim.cmd("redraw")
	else
		vim.cmd("nohlsearch")
	end
end, { desc = "Clear multicursors / search highlight" })

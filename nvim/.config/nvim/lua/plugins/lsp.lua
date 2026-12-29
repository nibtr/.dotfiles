return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		cmd = { "Mason", "MasonInstall", "MasonUpdate", "LspInfo" },
		dependencies = {
			-- Mason must be set up before its dependents
			{
				"mason-org/mason.nvim",
				---@module 'mason.settings'
				---@diagnostic disable-next-line: undefined-doc-name
				---@type MasonSettings
				---@diagnostic disable-next-line: missing-fields
				opts = {},
			},
			-- Maps LSP server names to Mason package names
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			-- Useful status updates for LSP.
			{ "j-hui/fidget.nvim", opts = {} },
			-- Allows extra capabilities provided by blink.cmp
			"saghen/blink.cmp",
		},
		config = function()
			local highlight_group = vim.api.nvim_create_augroup("lsp-highlight", { clear = true })

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
				callback = function(event)
					local builtin = require("telescope.builtin")
					local map = function(keys, func, desc, mode, opts)
						opts = vim.tbl_extend("force", { buffer = event.buf, desc = "LSP: " .. desc }, opts or {})
						vim.keymap.set(mode or "n", keys, func, opts)
					end

					map("gd", builtin.lsp_definitions, "[G]oto [D]efinition")
					map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
					-- nowait: don't pause for the built-in grn/gra/grr/gri mappings
					map("gr", builtin.lsp_references, "[G]oto [R]eferences", "n", { nowait = true })
					map("gI", builtin.lsp_implementations, "[G]oto [I]mplementation")
					map("<leader>D", builtin.lsp_type_definitions, "Type [D]efinition")
					map("<leader>s", builtin.lsp_document_symbols, "Document [S]ymbols")
					map("<leader>ws", builtin.lsp_dynamic_workspace_symbols, "[W]orkspace [S]ymbols")
					map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
					map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })
					map("K", function()
						vim.lsp.buf.hover({ border = "single", max_width = 120 })
					end, "Hover Documentation")

					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if not client then
						return
					end

					if client:supports_method("textDocument/documentHighlight", event.buf) then
						-- Avoid duplicates when several clients attach to one buffer
						vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = event.buf })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = highlight_group,
							callback = vim.lsp.buf.document_highlight,
						})
						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = highlight_group,
							callback = vim.lsp.buf.clear_references,
						})
					end

					if client:supports_method("textDocument/inlayHint", event.buf) then
						map("<leader>.", function()
							local filter = { bufnr = event.buf }
							vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
						end, "Toggle Inlay Hints")
					end
				end,
			})

			vim.api.nvim_create_autocmd("LspDetach", {
				group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
				callback = function(event)
					-- Keep highlighting if another attached client still supports it
					for _, c in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
						if
							c.id ~= event.data.client_id
							and c:supports_method("textDocument/documentHighlight", event.buf)
						then
							return
						end
					end
					vim.api.nvim_buf_call(event.buf, vim.lsp.buf.clear_references)
					vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = event.buf })
				end,
			})

			-- The Compose language server only attaches to this filetype
			vim.filetype.add({
				pattern = {
					[".*/docker%-compose[^/]*%.ya?ml"] = "yaml.docker-compose",
					[".*/compose[^/]*%.ya?ml"] = "yaml.docker-compose",
				},
			})

			-- Applies to every server
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			---@type table<string, vim.lsp.Config>
			local servers = {
				docker_compose_language_service = {},
				clangd = {},
				pyright = {},
				gopls = {},
				rust_analyzer = {
					settings = {
						["rust-analyzer"] = {
							cargo = { allFeatures = true },
						},
					},
				},
				marksman = {},
				ts_ls = {},
				bashls = {},
				zls = {},
				stylua = {}, -- Lua formatting
				lua_ls = {
					on_init = function(client)
						if client.workspace_folders then
							local path = client.workspace_folders[1].name
							if
								path ~= vim.fn.stdpath("config")
								and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
							then
								return
							end
						end

						---@diagnostic disable-next-line: param-type-mismatch
						client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
							runtime = {
								version = "LuaJIT",
								path = { "lua/?.lua", "lua/?/init.lua" },
							},
							workspace = {
								checkThirdParty = false,
								-- Neovim runtime only; much faster than every runtime path
								library = {
									vim.env.VIMRUNTIME,
									"${3rd}/luv/library",
									"${3rd}/busted/library",
								},
							},
						})
					end,
					settings = { Lua = {} },
				},
			}

			-- Formatters used in formatting.lua that are not already installed another way
			local formatters = { "prettierd", "isort", "black", "clang-format", "codespell", "mbake" }

			require("mason-tool-installer").setup({
				ensure_installed = vim.list_extend(vim.tbl_keys(servers), formatters),
			})

			for name, server in pairs(servers) do
				vim.lsp.config(name, server)
				vim.lsp.enable(name)
			end
		end,
	},
}

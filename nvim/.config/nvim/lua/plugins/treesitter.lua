return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local parsers = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim',
        'vimdoc', 'go', 'rust' }
      local ts = require('nvim-treesitter')

      -- get_installed() lists the parser dir on disk; keep the result and
      -- refresh it only when an install finishes
      local installed = {} ---@type table<string, boolean>
      local function refresh_installed()
        installed = {}
        for _, lang in ipairs(ts.get_installed('parsers')) do installed[lang] = true end
      end
      refresh_installed()

      ts.install(parsers):await(refresh_installed)

      ---@param buf integer
      ---@param language string
      local function treesitter_try_attach(buf, language)
        -- a parser install can finish after the buffer was closed
        if not vim.api.nvim_buf_is_valid(buf) then return end
        -- check if parser exists and load it
        if not vim.treesitter.language.add(language) then return end
        -- enables syntax highlighting and other treesitter features
        vim.treesitter.start(buf, language)

        -- enables treesitter based folds
        -- for more info on folds see `:help folds`
        -- set on the windows showing this buffer: focus may have moved during an install
        for _, win in ipairs(vim.fn.win_findbuf(buf)) do
          vim.wo[win][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo[win][0].foldmethod = 'expr'
          vim.wo[win][0].foldlevel = 99
        end

        -- enables treesitter based indentation
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end

      local available_parsers = ts.get_available()
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          local buf, filetype = args.buf, args.match

          local language = vim.treesitter.language.get_lang(filetype)
          if not language then return end

          if installed[language] then
            -- enable the parser if it is installed
            treesitter_try_attach(buf, language)
          elseif vim.tbl_contains(available_parsers, language) then
            -- if a parser is available in `nvim-treesitter` auto install it, and enable it after the installation is done
            ts.install(language):await(function()
              refresh_installed()
              treesitter_try_attach(buf, language)
            end)
          else
            -- try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
            treesitter_try_attach(buf, language)
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      enable = true,            -- Enable this plugin (Can be enabled/disabled later via commands)
      multiwindow = false,      -- Enable multiwindow support.
      max_lines = 2,            -- How many lines the window should span. Values <= 0 mean no limit.
      min_window_height = 0,    -- Minimum editor window height to enable context. Values <= 0 mean no limit.
      line_numbers = true,
      multiline_threshold = 20, -- Maximum number of lines to show for a single context
      trim_scope = 'outer',     -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
      mode = 'cursor',          -- Line used to calculate context. Choices: 'cursor', 'topline'
      -- Separator between context and content. Should be a single character string, like '-'.
      -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
      separator = nil,
      zindex = 20,     -- The Z-index of the context window
      on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
    },
    config = function(_, opts)
      local ts = require("treesitter-context")
      ts.setup(opts)
      vim.keymap.set("n", "\\c", function()
        ts.go_to_context(vim.v.count1)
      end, { silent = true, desc = "Jump to context (upwards)" })
    end
  }
}

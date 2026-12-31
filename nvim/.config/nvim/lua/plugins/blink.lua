return {
  {
    'saghen/blink.cmp',
    version = '1.*', -- release tags ship a prebuilt fuzzy matcher binary
    event = 'InsertEnter',
    opts = {
      keymap = {
        preset = 'none',
        ['<C-n>'] = { 'select_next', 'fallback' },
        ['<C-p>'] = { 'select_prev', 'fallback' },
        ['<C-u>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-d>'] = { 'scroll_documentation_down', 'fallback' },
        ['<CR>'] = { 'accept', 'fallback' },
        ['<C-y>'] = { 'show', 'fallback' },
        ['<C-e>'] = { 'cancel', 'fallback' },
        ['<C-k>'] = { 'show_documentation', 'hide_documentation', 'fallback' },
        ['<C-l>'] = { 'snippet_forward', 'fallback' },
        ['<C-h>'] = { 'snippet_backward', 'fallback' },
      },
      completion = {
        -- preselect the first item without inserting it (like completeopt noinsert)
        list = { selection = { preselect = true, auto_insert = false } },
        -- kind icon + label only: no source or description columns
        menu = { border = 'rounded', draw = { columns = { { 'kind_icon' }, { 'label' } } } },
        -- docs on demand (<C-k>) instead of a popup beside every item
        documentation = { auto_show = false, window = { border = 'rounded' } },
      },
      sources = {
        default = { 'lsp', 'path', 'snippets' },
      },
      -- Insert-mode completion only; the command line keeps the built-in behavior
      cmdline = { enabled = false },
    },
    opts_extend = { 'sources.default' },
  },
}

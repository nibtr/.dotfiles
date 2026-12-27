highlight clear

if exists("syntax_on")
  syntax reset
endif

set background=dark
let g:colors_name = "yourmom" " hehe :)

" Truecolor is required for the hex values; cterm values are only a fallback.
if has("termguicolors")
  set termguicolors
endif

" ======================
" Palette
" ======================

" Base
let s:black = ["#1e2024", "234"]
let s:white = ["#c6c8cc", "251"]
let s:gray  = ["#737983", "243"]
let s:dim   = ["#9096a0", "246"]   " punctuation: visible, but recedes

" UI (quietest to strongest)
let s:bg_alt    = ["#25282d", "235"]
let s:bg_ui     = ["#2c3036", "236"]
let s:reference = ["#353b45", "237"]
let s:visual    = ["#3b4556", "238"]

" Accents: one hue per token role, all at similar lightness/saturation
let s:keyword  = ["#88b8b2", "109"]  " teal
let s:function = ["#8fadcb", "110"]  " blue
let s:string   = ["#9dba8c", "108"]  " green
let s:type     = ["#d2bd8e", "180"]  " gold (UI: search, warnings, line number)
let s:type_dim = ["#c4b088", "180"]  " quieter gold, used only if type colour is on
let s:comment  = ["#848b96", "245"]  " cool gray, matches the rest of the palette

" Optional accents. Point these at an accent to turn them on.
let s:keyword_color = s:keyword      " s:white = no keyword colour (quietest)
let s:literal_color = s:white        " s:type  = make numbers/booleans stand out
let s:type_color    = s:white        " s:type_dim = gold types (currently off)

" Diagnostics
let s:error   = ["#d98383", "174"]
let s:warning = s:type
let s:info    = s:function
let s:hint    = s:gray

" Diff backgrounds (cterm values are dark greys; the 256 palette has no tints)
let s:diff_add    = ["#26332a", "236"]
let s:diff_delete = ["#3d2a2e", "237"]
let s:diff_change = ["#252f3d", "236"]
let s:diff_text   = ["#344660", "238"]

" Styles
let s:bold      = "bold"
let s:italic    = "italic"
let s:underline = "underline"
let s:undercurl = "undercurl"

" ======================
" Highlight helpers
" ======================
function! s:hl(group, attrs) abort
  let l:cmd = {
        \ "guifg": "NONE", "guibg": "NONE", "gui": "NONE", "guisp": "NONE",
        \ "ctermfg": "NONE", "ctermbg": "NONE", "cterm": "NONE"
        \ }

  if has_key(a:attrs, "fg")
    let [l:cmd.guifg, l:cmd.ctermfg] = a:attrs.fg
  endif
  if has_key(a:attrs, "bg")
    let [l:cmd.guibg, l:cmd.ctermbg] = a:attrs.bg
  endif
  if has_key(a:attrs, "sp")
    let l:cmd.guisp = a:attrs.sp[0]
  endif
  if has_key(a:attrs, "style")
    let l:cmd.gui = a:attrs.style
    let l:cmd.cterm = a:attrs.style
  endif

  execute "highlight " . a:group . " "
        \ . join(map(items(l:cmd), 'v:val[0] . "=" . v:val[1]'), " ")
endfunction

function! s:hl_many(groups, attrs) abort
  for l:group in a:groups
    call s:hl(l:group, a:attrs)
  endfor
endfunction

" ======================
" UI
" ======================
call s:hl("Normal",      { "fg": s:white, "bg": s:black })
call s:hl("NormalNC",    { "fg": s:white, "bg": s:black })
call s:hl("NormalFloat", { "fg": s:white, "bg": s:bg_alt })
call s:hl("FloatBorder", { "fg": s:gray,  "bg": s:bg_alt })
call s:hl("FloatTitle",  { "fg": s:function, "bg": s:bg_alt, "style": s:bold })

call s:hl("Cursor",       { "fg": s:black, "bg": s:white })
call s:hl("lCursor",      { "fg": s:black, "bg": s:white })
call s:hl("TermCursor",   { "fg": s:black, "bg": s:white })
call s:hl_many(["CursorLine", "CursorColumn", "ColorColumn"], { "bg": s:bg_alt })
call s:hl("MatchParen", { "fg": s:white, "bg": s:visual, "style": s:bold })

call s:hl("LineNr",       { "fg": s:gray })
call s:hl("CursorLineNr", { "fg": s:type, "style": s:bold })
call s:hl("SignColumn",   { "fg": s:gray, "bg": s:black })
call s:hl("WinSeparator", { "fg": s:reference })
call s:hl("VertSplit",    { "fg": s:reference })
call s:hl("EndOfBuffer",  { "fg": s:black })
call s:hl("NonText",      { "fg": s:reference })
call s:hl("Whitespace",   { "fg": s:reference })
call s:hl("SpecialKey",   { "fg": s:reference })
call s:hl("Conceal",      { "fg": s:gray })

call s:hl("StatusLine",   { "fg": s:white, "bg": s:bg_ui })
call s:hl("StatusLineNC", { "fg": s:gray,  "bg": s:bg_alt })
call s:hl("WinBar",       { "fg": s:white, "bg": s:black })
call s:hl("WinBarNC",     { "fg": s:gray,  "bg": s:black })

call s:hl("TabLine",     { "fg": s:gray,  "bg": s:bg_alt })
call s:hl("TabLineSel",  { "fg": s:white, "bg": s:bg_ui, "style": s:bold })
call s:hl("TabLineFill", { "bg": s:bg_alt })

call s:hl("Pmenu",      { "fg": s:white, "bg": s:bg_alt })
call s:hl_many(["PmenuSel", "WildMenu"],
      \ { "fg": s:white, "bg": s:visual, "style": s:bold })
call s:hl("PmenuSbar",  { "bg": s:bg_ui })
call s:hl("PmenuThumb", { "bg": s:visual })

call s:hl("Visual",       { "bg": s:visual })
call s:hl("QuickFixLine", { "bg": s:visual })
call s:hl("FoldColumn",   { "fg": s:gray, "bg": s:black })
call s:hl("Folded",       { "fg": s:gray, "bg": s:bg_alt })

" Current match is distinct from the other matches
call s:hl("Search",    { "fg": s:black, "bg": s:type })
call s:hl("CurSearch", { "fg": s:black, "bg": s:function, "style": s:bold })
call s:hl_many(["IncSearch", "Substitute"],
      \ { "fg": s:black, "bg": s:function })

" ======================
" Syntax (Vim + Tree-sitter)
" Keywords teal, function definitions blue, strings green.
" Everything else is plain text, including types; punctuation is dimmed gray.
" Gold is reserved for UI (search, warnings, line number, command mode).
"
" Tree-sitter captures fall back automatically (@keyword.return -> @keyword,
" @function.method -> @function, etc.), so only the base captures are set,
" plus the ones that deliberately differ.
" ======================
call s:hl_many(["Comment", "@comment"], { "fg": s:comment, "style": s:italic })
call s:hl_many(["String", "@string", "Character", "@character"],
      \ { "fg": s:string })
call s:hl_many(["Identifier", "@variable", "@variable.parameter",
      \ "@variable.member", "@property"],
      \ { "fg": s:white })

" Definitions are blue, calls are plain, so you can scan a file by what's defined
call s:hl_many(["Function", "@function", "@function.method"],
      \ { "fg": s:function })
call s:hl_many(["@function.call", "@function.method.call",
      \ "@function.builtin", "@constructor"],
      \ { "fg": s:white })

" Keywords: colour only, no bold. Add "style": s:bold for more weight.
call s:hl_many(["Statement", "Keyword", "Conditional", "Repeat", "Label",
      \ "Exception", "@keyword"],
      \ { "fg": s:keyword_color })

" Types are plain by default. Gold is reserved for UI "look here" signals.
" Set s:type_color = s:type_dim in the palette to colour types gold.
call s:hl_many(["Type", "@type", "@type.builtin", "@type.definition"],
      \ { "fg": s:type_color })

call s:hl_many(["Constant", "@constant", "@constant.builtin",
      \ "Number", "Float", "Boolean", "@number", "@number.float", "@boolean"],
      \ { "fg": s:literal_color })

call s:hl_many(["PreProc", "Special", "SpecialChar", "@string.escape",
      \ "@tag", "@attribute", "@module"],
      \ { "fg": s:white })

call s:hl_many(["Operator", "@operator", "Delimiter", "@punctuation",
      \ "@punctuation.bracket", "@punctuation.delimiter"],
      \ { "fg": s:dim })

call s:hl("Title",     { "fg": s:function, "style": s:bold })
call s:hl("Directory", { "fg": s:function })

call s:hl("Underlined", { "style": s:underline })
call s:hl("Todo", { "fg": s:white, "style": s:bold . "," . s:italic })

" ======================
" Markdown
" ======================
call s:hl("@markup.heading",    { "fg": s:function, "style": s:bold })
call s:hl("@markup.strong",     { "style": s:bold })
call s:hl("@markup.italic",     { "style": s:italic })
call s:hl("@markup.strikethrough", { "fg": s:gray })
call s:hl("@markup.raw",        { "fg": s:string })
call s:hl("@markup.link",       { "fg": s:function })
call s:hl("@markup.link.url",   { "fg": s:dim, "style": s:underline })
call s:hl("@markup.list",       { "fg": s:dim })
call s:hl("@markup.quote",      { "fg": s:comment, "style": s:italic })

" ======================
" Diff
" ======================
call s:hl("DiffAdd",     { "bg": s:diff_add })
" Diffview copies this for removed lines, so keep the red here
call s:hl("DiffDelete",  { "bg": s:diff_delete })
call s:hl("DiffChange",  { "bg": s:diff_change })
call s:hl("DiffText",    { "bg": s:diff_text })
call s:hl("diffAdded",   { "fg": s:string })
call s:hl("diffRemoved", { "fg": s:error })

" Diffview filler for missing lines: kept faint
call s:hl("DiffviewDiffDeleteDim", { "fg": s:bg_ui, "bg": s:black })

" Gitsigns inline preview of removed lines
call s:hl("GitSignsDeletePreview", { "bg": s:diff_delete })

" ======================
" Spell
" ======================
call s:hl("SpellBad", { "style": s:undercurl, "sp": s:error })
call s:hl_many(["SpellCap", "SpellLocal", "SpellRare"],
      \ { "style": s:undercurl, "sp": s:gray })

" ======================
" Tree-sitter context
" ======================
call s:hl("TreesitterContext",           { "bg": s:bg_alt })
call s:hl("TreesitterContextLineNumber", { "fg": s:gray, "bg": s:bg_alt })
call s:hl("TreesitterContextSeparator",  { "fg": s:reference })

" ======================
" Neo-tree
" ======================
call s:hl_many(["NeoTreeDirectoryIcon", "NeoTreeDirectoryName"],
      \ { "fg": s:function })
call s:hl("NeoTreeRootName", { "fg": s:function, "style": s:bold })

" ======================
" Telescope
" ======================
call s:hl("TelescopeMatching",  { "fg": s:function, "style": s:bold })
call s:hl("TelescopeSelection", { "fg": s:white, "bg": s:bg_ui })

" ======================
" Diagnostics & messages
" ======================
call s:hl("DiagnosticError", { "fg": s:error })
call s:hl("DiagnosticWarn",  { "fg": s:warning })
call s:hl("DiagnosticInfo",  { "fg": s:info })
call s:hl("DiagnosticHint",  { "fg": s:hint })

call s:hl("DiagnosticUnderlineError", { "style": s:undercurl, "sp": s:error })
call s:hl("DiagnosticUnderlineWarn",  { "style": s:undercurl, "sp": s:warning })
call s:hl("DiagnosticUnderlineInfo",  { "style": s:undercurl, "sp": s:info })
call s:hl("DiagnosticUnderlineHint",  { "style": s:undercurl, "sp": s:hint })

call s:hl("Error",      { "fg": s:error })
call s:hl("ErrorMsg",   { "fg": s:error })
call s:hl("WarningMsg", { "fg": s:warning })
call s:hl("MoreMsg",    { "fg": s:string })
call s:hl("Question",   { "fg": s:info })

" ======================
" Git signs
" ======================
call s:hl("GitSignsAdd",    { "fg": s:string })
call s:hl("GitSignsChange", { "fg": s:warning })
call s:hl("GitSignsDelete", { "fg": s:error })

" ======================
" Mini.statusline
" ======================
call s:hl("MiniStatuslineFilename", { "fg": s:white, "bg": s:bg_ui })
call s:hl("MiniStatuslineInactive", { "fg": s:gray,  "bg": s:bg_alt })

for [s:mode, s:color] in [
      \ ["Normal", s:function], ["Insert", s:string], ["Visual", s:white],
      \ ["Replace", s:error], ["Command", s:type]
      \ ]
  call s:hl("MiniStatuslineMode" . s:mode,
        \ { "fg": s:black, "bg": s:color, "style": s:bold })
endfor
unlet s:mode s:color

" ======================
" LSP references
" ======================
call s:hl_many(["LspReferenceText", "LspReferenceRead", "LspReferenceWrite"],
      \ { "bg": s:reference })

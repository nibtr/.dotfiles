highlight clear

if exists("syntax_on")
  syntax reset
endif

set background=dark
let g:colors_name = "yourmom" " hehe :)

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
let s:type     = ["#d2bd8e", "180"]  " gold
let s:comment  = ["#8a8880", "244"]

" Diagnostics
let s:error   = ["#d98383", "174"]
let s:warning = s:type
let s:info    = s:function
let s:hint    = s:gray

" Diff backgrounds
let s:diff_add    = ["#26332a", "22"]
let s:diff_delete = ["#3d2a2e", "52"]
let s:diff_change = ["#252f3d", "17"]
let s:diff_text   = ["#344660", "24"]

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
call s:hl("NormalFloat", { "fg": s:white, "bg": s:bg_alt })
call s:hl("FloatBorder", { "fg": s:gray,  "bg": s:bg_alt })

call s:hl_many(["CursorLine", "ColorColumn"], { "bg": s:bg_alt })
call s:hl("MatchParen", { "fg": s:white, "bg": s:visual, "style": s:bold })

call s:hl("LineNr",       { "fg": s:gray })
call s:hl("CursorLineNr", { "fg": s:type, "style": s:bold })
call s:hl("SignColumn",   { "fg": s:gray, "bg": s:black })
call s:hl("WinSeparator", { "fg": s:bg_ui })
call s:hl("VertSplit",    { "fg": s:bg_ui })
call s:hl("EndOfBuffer",  { "fg": s:black })
call s:hl("NonText",      { "fg": s:reference })
call s:hl("Whitespace",   { "fg": s:reference })

call s:hl("StatusLine",   { "fg": s:white, "bg": s:bg_ui })
call s:hl("StatusLineNC", { "fg": s:gray,  "bg": s:bg_alt })

call s:hl("Pmenu",      { "fg": s:white, "bg": s:bg_alt })
call s:hl("PmenuSel",   { "fg": s:white, "bg": s:visual, "style": s:bold })
call s:hl("PmenuSbar",  { "bg": s:bg_ui })
call s:hl("PmenuThumb", { "bg": s:visual })

call s:hl("Visual",     { "bg": s:visual })
call s:hl("FoldColumn", { "fg": s:gray, "bg": s:black })
call s:hl("Folded",     { "fg": s:gray, "bg": s:bg_alt })

call s:hl_many(["Search", "CurSearch"], { "fg": s:black, "bg": s:type })
call s:hl("IncSearch", { "fg": s:black, "bg": s:function })

" ======================
" Syntax (Vim + Tree-sitter)
" Keywords teal, functions blue, strings green, types gold (see TYPES ACCENT).
" Everything else is plain text; punctuation is dimmed gray.
" Gold is also used for UI accents (search, warnings, line number).
" ======================
call s:hl_many(["Comment", "@comment"], { "fg": s:comment, "style": s:italic })
call s:hl_many(["String", "@string", "Character", "@character"],
      \ { "fg": s:string })
call s:hl_many(["Identifier", "@variable", "@variable.parameter",
      \ "@variable.member", "@property", "@field", "@parameter"],
      \ { "fg": s:white })

call s:hl_many(["Function", "@function", "@function.method",
      \ "@function.call", "@function.builtin", "@constructor"],
      \ { "fg": s:function })

call s:hl_many(["Statement", "@keyword", "@conditional", "@repeat",
      \ "@keyword.return", "@keyword.function", "@keyword.import"],
      \ { "fg": s:keyword, "style": s:bold })

" TYPES ACCENT: change s:type to s:white to turn the gold off
call s:hl_many(["Type", "@type", "@type.builtin", "@type.definition"], { "fg": s:type })

call s:hl_many(["Constant", "@constant", "@constant.builtin",
      \ "Number", "Float", "Boolean", "@number", "@float", "@boolean",
      \ "PreProc", "Special", "SpecialChar", "@string.escape",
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
call s:hl("TreesitterContextSeparator",  { "fg": s:bg_ui })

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

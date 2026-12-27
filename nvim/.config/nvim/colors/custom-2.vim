highlight clear

if exists("syntax_on")
  syntax reset
endif

set background=dark
let g:colors_name = "custom-2"

" ======================
" Palette
" ======================

" Base
let s:black = ["#1c1c1c", "234"]
let s:white = ["#b8b8b8", "249"]   " was #d0d0d0 / 252
let s:gray  = ["#6c6c6c", "242"]   " was #7c7c7c / 243

" UI
let s:bg_alt  = ["#242424", "235"]
let s:bg_ui   = ["#303030", "236"]
let s:bg_diff = ["#383838", "237"]
let s:visual  = ["#505050", "240"]

" Syntax
let s:function = ["#8eb1d4", "110"]
let s:keyword  = ["#7fa8a8", "109"]
let s:string   = ["#95c076", "107"]
let s:type     = ["#d4b46e", "179"]   " was #e4c27a / 180
let s:constant = ["#8fbf9f", "108"]
let s:number   = ["#c9967d", "174"]
let s:comment  = ["#9a7f5c", "137"]
let s:accent   = ["#a88f5a", "137"]   " muted gold for backgrounds

" Diagnostics
let s:error   = ["#ff5f5f", "203"]
let s:warning = s:type
let s:info    = s:function
let s:hint    = s:gray

" Soft red/green for removed/added lines (diffs, git signs)
let s:diff_red   = ["#cc7a7a", "167"]
let s:diff_green = ["#8aae7a", "108"]

" Styles
let s:bold      = "bold"
let s:italic    = "italic"
let s:underline = "underline"

" ======================
" Highlight helpers
" ======================
function! s:hl(group, attrs) abort
  let l:attrs = copy(a:attrs)

  if has_key(l:attrs, "fg")
    let l:attrs["guifg"] = l:attrs["fg"][0]
    let l:attrs["ctermfg"] = l:attrs["fg"][1]
    unlet l:attrs["fg"]
  endif

  if has_key(l:attrs, "bg")
    let l:attrs["guibg"] = l:attrs["bg"][0]
    let l:attrs["ctermbg"] = l:attrs["bg"][1]
    unlet l:attrs["bg"]
  endif

  if has_key(l:attrs, "style")
    let l:attrs["gui"] = l:attrs["style"]
    let l:attrs["cterm"] = l:attrs["style"]
    unlet l:attrs["style"]
  endif

  let l:defaults = {
        \ "guifg": "NONE",
        \ "guibg": "NONE",
        \ "gui": "NONE",
        \ "guisp": "NONE",
        \ "ctermfg": "NONE",
        \ "ctermbg": "NONE",
        \ "cterm": "NONE"
        \ }

  call extend(l:defaults, l:attrs, "force")

  let l:cmd = "highlight " . a:group

  for [l:key, l:value] in items(l:defaults)
    let l:cmd .= " " . l:key . "=" . l:value
  endfor

  execute l:cmd
endfunction

function! s:hl_many(groups, attrs) abort
  for l:group in a:groups
    call s:hl(l:group, a:attrs)
  endfor
endfunction

" ======================
" UI
" ======================
call s:hl("Normal", {
      \ "fg": s:white,
      \ "bg": s:black
      \ })

call s:hl("NormalFloat", {
      \ "fg": s:white,
      \ "bg": s:bg_ui
      \ })

call s:hl_many([
      \ "CursorLine",
      \ "ColorColumn",
      \ "MatchParen"
      \ ], { "bg": s:bg_ui })

call s:hl("LineNr",       { "fg": s:gray })
call s:hl("CursorLineNr", { "fg": s:type })

call s:hl("WinSeparator", { "fg": s:bg_ui })
call s:hl("EndOfBuffer",  { "fg": s:black })

call s:hl("StatusLine", {
      \ "fg": s:white,
      \ "bg": s:bg_ui,
      \ "style": s:bold
      \ })

call s:hl("StatusLineNC", {
      \ "fg": s:gray,
      \ "bg": s:bg_ui
      \ })

call s:hl("Pmenu", {
      \ "fg": s:white,
      \ "bg": s:bg_ui
      \ })

call s:hl("PmenuSel", {
      \ "fg": s:black,
      \ "bg": s:type
      \ })

call s:hl("PmenuSbar",  { "bg": s:bg_ui })
call s:hl("PmenuThumb", { "bg": s:bg_alt })

call s:hl("Visual", { "bg": s:visual })

call s:hl("FoldColumn", {
      \ "fg": s:gray,
      \ "bg": s:black
      \ })

call s:hl("Folded", {
      \ "fg": s:gray,
      \ "bg": s:bg_alt
      \ })

call s:hl_many(
      \ ["Search", "CurSearch"],
      \ { "fg": s:black, "bg": s:type })

call s:hl("IncSearch", {
      \ "fg": s:black,
      \ "bg": s:comment
      \ })

" ======================
" Syntax
" ======================
call s:hl("Comment",    { "fg": s:comment })
call s:hl("Constant",   { "fg": s:constant })
call s:hl("String",     { "fg": s:string })
call s:hl("Identifier", { "fg": s:white })
call s:hl("Function",   { "fg": s:function })

call s:hl("Statement",  { "fg": s:keyword })

call s:hl("Type", {
      \ "fg": s:type,
      \ "style": s:bold
      \ })

call s:hl("PreProc",    { "fg": s:constant })
call s:hl("Special",    { "fg": s:constant })

call s:hl("Underlined", { "style": s:underline })

call s:hl("Todo", {
      \ "fg": s:comment,
      \ "style": s:italic
      \ })

" Numbers
call s:hl_many([
      \ "Number",
      \ "Float",
      \ "Boolean"
      \ ], { "fg": s:number })

" ======================
" Diff
" ======================
call s:hl("DiffAdd", {
      \ "bg": ["#212d21", "22"]
      \ })

call s:hl("DiffDelete", {
      \ "fg": ["#8a5a5a", "95"],
      \ "bg": ["#2e2323", "52"]
      \ })

call s:hl("DiffChange", {
      \ "bg": ["#202830", "17"]
      \ })

call s:hl("DiffText", { "bg": s:bg_diff })

call s:hl("diffAdded",   { "fg": s:diff_green })
call s:hl("diffRemoved", { "fg": s:diff_red })

" ======================
" Spell
" ======================
call s:hl_many([
      \ "SpellBad",
      \ "SpellCap",
      \ "SpellLocal",
      \ "SpellRare"
      \ ], { "style": s:underline })

" ======================
" Tree-sitter
" ======================
call s:hl("@comment",   { "fg": s:comment })
call s:hl("@string",    { "fg": s:string })
call s:hl("@constant",  { "fg": s:constant })

call s:hl_many([
      \ "@function",
      \ "@function.method"
      \ ], { "fg": s:function })

call s:hl_many([
      \ "@keyword",
      \ "@conditional",
      \ "@repeat"
      \ ], { "fg": s:keyword })

call s:hl_many([
      \ "@type",
      \ "@type.builtin",
      \ "@type.definition"
      \ ], { "fg": s:type })

call s:hl("@variable", { "fg": s:white })

call s:hl_many([
      \ "@number",
      \ "@float",
      \ "@boolean"
      \ ], { "fg": s:number })

" Diff captures
call s:hl("@diff.minus", { "fg": s:diff_red })
call s:hl("@diff.plus",  { "fg": s:diff_green })

call s:hl("TreesitterContext", {
      \ "bg": s:bg_ui
      \ })

call s:hl("TreesitterContextLineNumber", {
      \ "fg": s:comment,
      \ "bg": s:bg_ui
      \ })

call s:hl("TreesitterContextSeparator", {
      \ "fg": s:type
      \ })

" ======================
" Neo-tree
" ======================
call s:hl_many([
      \ "NeoTreeDirectoryIcon",
      \ "NeoTreeDirectoryName"
      \ ], { "fg": s:function })

call s:hl("NeoTreeRootName", {
      \ "fg": s:function,
      \ "style": s:bold
      \ })

" ======================
" Telescope
" ======================
call s:hl("TelescopeMatching", {
      \ "fg": s:comment,
      \ "style": s:bold
      \ })

call s:hl("TelescopeSelection", {
      \ "fg": s:white,
      \ "bg": s:bg_ui
      \ })

" ======================
" Diagnostics & messages
" ======================
call s:hl("DiagnosticError", { "fg": s:error })
call s:hl("DiagnosticWarn",  { "fg": s:warning })
call s:hl("DiagnosticInfo",  { "fg": s:info })
call s:hl("DiagnosticHint",  { "fg": s:hint })

call s:hl("Error",      { "fg": s:error })
call s:hl("ErrorMsg",   { "fg": s:error })
call s:hl("WarningMsg", { "fg": s:warning })
call s:hl("MoreMsg",    { "fg": s:string })
call s:hl("Question",   { "fg": s:info })

" ======================
" Git signs
" ======================
call s:hl("GitSignsAdd",    { "fg": s:diff_green })
call s:hl("GitSignsChange", { "fg": s:warning })
call s:hl("GitSignsDelete", { "fg": s:diff_red })

" ======================
" Mini.statusline
" ======================
call s:hl("MiniStatuslineFilename", {
      \ "fg": s:white,
      \ "bg": s:bg_ui
      \ })

call s:hl("MiniStatuslineInactive", {
      \ "fg": s:gray,
      \ "bg": s:bg_ui
      \ })

call s:hl("MiniStatuslineModeNormal", {
      \ "fg": s:black,
      \ "bg": s:type,
      \ "style": s:bold
      \ })

call s:hl("MiniStatuslineModeInsert", {
      \ "fg": s:black,
      \ "bg": s:string,
      \ "style": s:bold
      \ })

call s:hl("MiniStatuslineModeVisual", {
      \ "fg": s:black,
      \ "bg": s:constant,
      \ "style": s:bold
      \ })

call s:hl("MiniStatuslineModeReplace", {
      \ "fg": s:black,
      \ "bg": s:error,
      \ "style": s:bold
      \ })

call s:hl("MiniStatuslineModeCommand", {
      \ "fg": s:black,
      \ "bg": s:comment,
      \ "style": s:bold
      \ })

" ======================
" LSP references
" ======================
let s:reference_bg = ["#4a4a4a", "239"]

call s:hl_many([
      \ "LspReferenceText",
      \ "LspReferenceRead",
      \ "LspReferenceWrite"
      \ ], { "bg": s:reference_bg })

" Others
call s:hl("NonText",     { "fg": s:visual })
call s:hl("Whitespace",  { "fg": s:visual })
call s:hl("Directory",   { "fg": s:function })
call s:hl("Title",       { "fg": s:type, "style": s:bold })
call s:hl("SignColumn",  { "bg": s:black })

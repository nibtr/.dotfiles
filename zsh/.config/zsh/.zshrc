# direnv: load .envrc of the starting directory here, before the instant prompt.
# Its messages would otherwise print after the preamble and trigger p10k's
# "console output during initialization" warning. The hook is set up at the end.
(( $+commands[direnv] )) && emulate zsh -c "$(direnv export zsh)"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Plugins: antidote builds a static file from .zsh_plugins.txt (compinit runs inside it)
[[ -d ~/.antidote ]] || git clone -q --depth=1 https://github.com/mattmc3/antidote.git ~/.antidote
if [[ ! $ZDOTDIR/.zsh_plugins.zsh -nt $ZDOTDIR/.zsh_plugins.txt ]]; then
  (source ~/.antidote/antidote.zsh && antidote bundle <$ZDOTDIR/.zsh_plugins.txt >|$ZDOTDIR/.zsh_plugins.zsh)
fi
source $ZDOTDIR/.zsh_plugins.zsh

# History (set here, not in .zshenv)
HISTFILE="$ZDOTDIR/.zsh_history"  # History filepath
HISTSIZE=10000                    # Maximum events for internal history
SAVEHIST=10000                    # Maximum events in history file

# Zsh Options
setopt HIST_IGNORE_ALL_DUPS     # Delete an old recorded event if a new event is a duplicate.
setopt HIST_FIND_NO_DUPS         # Do not display a previously found event.
setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space.
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
setopt SHARE_HISTORY             # Share history between all sessions.
setopt HIST_VERIFY               # Do not execute immediately upon history expansion.
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT
setopt AUTO_LIST            # Automatically list choices on ambiguous completion.
setopt COMPLETE_IN_WORD     # Complete from both ends of a word.

# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# Completion
source $XDG_CONFIG_HOME/zsh/completion.zsh

# Aliases
source $XDG_CONFIG_HOME/zsh/aliases

# Functions
source $XDG_CONFIG_HOME/zsh/functions.zsh

# Source the output of `<tool> <args>` from a cache instead of forking it every
# startup. The cache name holds the resolved binary path, which includes the
# version for Homebrew, so an upgrade builds a fresh file.
_source_cached() {
  (( $+commands[$1] )) || return
  local file="$XDG_CACHE_HOME/zsh/init-${1}-${${commands[$1]:A}//\//_}.zsh"
  if [[ ! -s $file ]]; then
    mkdir -p "${file:h}" && "$@" >| "$file" || { rm -f "$file"; return 1 }
  fi
  source "$file"
}

# fzf
_source_cached fzf --zsh
_fzf_compgen_path() {
    fd --hidden --exclude .git . "$1"
}
_fzf_compgen_dir() {
    fd --type=d --hidden --exclude .git . "$1"
}

# nvm: loading it is slow, so put the newest installed node on PATH
# and only load nvm itself the first time it is used
path=($NVM_DIR/versions/node/*/bin(N/nOn[1]) $path)
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  nvm() {
    unfunction nvm
    source "$NVM_DIR/nvm.sh"
    [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
    nvm "$@"
  }
fi

# opam (ocaml)
#[[ ! -r "$HOME/.opam/opam-init/init.zsh" ]] || source "$HOME/.opam/opam-init/init.zsh" > /dev/null 2> /dev/null

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh
(( ! ${+functions[p10k]} )) || p10k finalize

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# PATH: .zshenv builds it, but macOS /etc/zprofile (path_helper) reorders it
# for login shells, so the entries that must come first are put back here
typeset -U path PATH  # no duplicates
path=($HOME/.opencode/bin /opt/homebrew/bin /opt/homebrew/sbin $HOME/.orbstack/bin $path)
export PATH

# direnv: reload .envrc when changing directory (see the top of this file)
emulate zsh -c '_source_cached direnv hook zsh'

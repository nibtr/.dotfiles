# ZDOTDIR is inherited by nested shells, so zsh looks here instead of ~/.zshenv.
# Load it for interactive shells (tmux panes, `exec zsh`) to pick up edits.
# Scripts are skipped so they keep the caller's PATH (virtualenvs, nvm).
[[ -o interactive ]] && source "$HOME/.zshenv"

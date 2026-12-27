# Linux interactive config. Sourced at the end of .zshrc.

# Start ssh-agent
source $XDG_CONFIG_HOME/zsh/ssh_agent.zsh

# LS_COLORS
eval "$(dircolors -b)"

# GNU grep: PCRE and case-insensitive
alias grep='grep -P -i --color=auto'

# system
alias suspend='sudo pm-suspend'

# xbps-install
alias xu='sudo xbps-install -Suv'
alias xi='sudo xbps-install -Sv'
alias xr='sudo xbps-remove -v'
alias xq='xbps-query -v'

# fonts
alias fonts='fc-cache -f -v'

# others
alias history='history | fzf'
alias fe='thunar'
alias open='xdg-open'

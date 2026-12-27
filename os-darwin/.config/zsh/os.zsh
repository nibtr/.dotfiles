# macOS interactive config. Sourced at the end of .zshrc.

# /etc/zprofile (path_helper) reorders PATH after .zshenv, so put these back in front
path=(/opt/homebrew/bin /opt/homebrew/sbin $HOME/.orbstack/bin $path)

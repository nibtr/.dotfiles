# macOS environment. Sourced at the end of ~/.zshenv.

[[ -d "$HOME/.orbstack/bin" ]] && PATH="$HOME/.orbstack/bin:$PATH"
[[ -d /opt/homebrew/bin ]] && PATH=/opt/homebrew/bin:$PATH
[[ -d /opt/homebrew/opt/libpq/bin ]] && PATH="/opt/homebrew/opt/libpq/bin:$PATH"

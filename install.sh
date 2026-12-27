#!/usr/bin/env bash
# Link the dotfiles with GNU stow: the shared packages plus the one for this OS.
#
#   ./install.sh            link everything
#   ./install.sh --dry-run  show what would be linked or moved, change nothing
#
# DOTFILES_OS=linux|darwin overrides the OS detection (for testing).
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
REPO=$(pwd -P)

SHARED_PACKAGES=(alacritty git nvim scripts tmux wallpapers zsh)
# Config folders that the os-* packages add files to
SPLIT_CONFIG_DIRS=(alacritty tmux zsh)

case "${DOTFILES_OS:-$(uname -s)}" in
  Linux | linux) os=linux ;;
  Darwin | darwin) os=darwin ;;
  *)
    echo "Unsupported OS: ${DOTFILES_OS:-$(uname -s)}" >&2
    exit 1
    ;;
esac

dry_run=0
stow_flags=(--target "$HOME")
case "${1:-}" in
  "") ;;
  -n | --dry-run)
    dry_run=1
    stow_flags+=(--no --verbose)
    ;;
  *)
    echo "Usage: $0 [-n|--dry-run]" >&2
    exit 1
    ;;
esac

if ! command -v stow >/dev/null 2>&1; then
  echo "stow is not installed" >&2
  exit 1
fi

# Older setups linked a whole config folder (~/.config/zsh, ...) into this repo, so files the
# tools write there (zsh history, .p10k.zsh, tmux plugins) live inside the repo, untracked.
# The os-* packages add files to the same folders, so stow replaces that link with a real
# folder of per-file links. Move the untracked files into the real folder first, so they
# stay where the tools expect them.
split_config_dir() {
  local link="$HOME/.config/$1" target entry

  [[ -L $link ]] || return 0
  target=$(cd "$link" 2>/dev/null && pwd -P) || return 0
  [[ $target == "$REPO"/* ]] || return 0

  echo "Splitting $link into a real folder"
  if ((!dry_run)); then
    rm "$link"
    mkdir "$link"
  fi

  while IFS= read -r -d '' entry; do
    [[ -z $(git ls-files -- "$entry") ]] || continue # tracked: stow links it
    echo "  keep untracked: $(basename "$entry")"
    if ((!dry_run)); then
      mv -- "$entry" "$link/"
    fi
  done < <(find "$target" -mindepth 1 -maxdepth 1 -print0)
}

for dir in "${SPLIT_CONFIG_DIRS[@]}"; do
  split_config_dir "$dir"
done

# The zsh history file was renamed from .zhistory to .zsh_history
old_history="$HOME/.config/zsh/.zhistory"
new_history="$HOME/.config/zsh/.zsh_history"
if [[ -f $old_history && ! -e $new_history ]]; then
  echo "Renaming $old_history to .zsh_history"
  if ((!dry_run)); then
    mv -- "$old_history" "$new_history"
  fi
fi

echo "OS: $os"
stow "${stow_flags[@]}" "${SHARED_PACKAGES[@]}" "os-$os"

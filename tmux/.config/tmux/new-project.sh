#!/usr/bin/env bash
# Pick a parent dir, name a new folder, open a tmux session in it.

# Where to search and how deep
ROOT="${PROJECT_ROOT:-$HOME}"
DEPTH=3

parent=$({ echo "$ROOT"; find "$ROOT" -mindepth 1 -maxdepth "$DEPTH" \
    \( -name '.*' -o -name node_modules \) -prune -o -type d -print 2>/dev/null; } |
    fzf --reverse --prompt='Create in> ') || exit 0

printf 'Parent: %s\n' "$parent"
read -r -e -p 'New dir name: ' name
[ -n "$name" ] || exit 0

dir="${parent%/}/${name%/}"
mkdir -p -- "$dir" || { read -r -p 'Press Enter to close'; exit 1; }

# tmux doesn't allow . or : in session names
session=$(basename -- "$dir" | tr '.:' '__')

# Same name already used for another path: prefix the parent's name
if tmux has-session -t "=$session" 2>/dev/null &&
    [ "$(tmux display -p -t "=$session:" '#{session_path}')" != "$dir" ]; then
    session="$(basename -- "$(dirname -- "$dir")" | tr '.:' '__')_$session"
fi

tmux has-session -t "=$session" 2>/dev/null ||
    tmux new-session -d -s "$session" -c "$dir"
tmux switch-client -t "=$session"

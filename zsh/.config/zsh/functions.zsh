# gco: pick a branch with fzf (recent first); with arguments, plain git checkout
unalias gco 2>/dev/null  # also defined by the OMZ git plugin
function gco {
  if (( $# )); then
    git checkout "$@"
    return
  fi
  git rev-parse --git-dir >/dev/null || return

  local pick
  # Lines are "<name>\t<full ref>"; a remote branch is listed once, without its remote
  pick=$(
    git for-each-ref --sort=-committerdate --format='%(refname)' refs/heads refs/remotes |
      awk '{ n = $0; sub("^refs/(heads|remotes/[^/]+)/", "", n)
             if (n != "HEAD" && !seen[n]++) print n "\t" $0 }' |
      fzf --height=60% --reverse --prompt='checkout> ' --delimiter='\t' --with-nth=1 \
          --preview='git log --oneline --graph --color=always -30 {2}'
  ) || return 0
  git checkout "${pick%%$'\t'*}"
}
compdef _git gco=git-checkout

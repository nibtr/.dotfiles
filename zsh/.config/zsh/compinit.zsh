# Runs between zsh-completions (fpath) and fzf-tab (needs compinit loaded first).
# Rebuild the dump once a day, otherwise skip the security check.
autoload -Uz compinit
() {
  setopt local_options extended_glob
  if [[ -n $ZDOTDIR/.zcompdump(#qN.mh+24) ]]; then compinit; else compinit -C; fi
}
_comp_options+=(globdots) # With hidden files

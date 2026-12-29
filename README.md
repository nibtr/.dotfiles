# .dotfiles

My Linux dotfiles, for backup and a consistent setup across machines. They are managed with [GNU stow](https://www.gnu.org/software/stow/).

>[!NOTE]
> The configurations are curated to fit my workflow and may not fit everyone else's.

>[!NOTE]
> This is the `main` branch, for Linux. The macOS setup is on the `macos` branch.

## Content

| Folder       | What it is                                                    |
| ------------ | ------------------------------------------------------------- |
| `alacritty`  | Terminal config                                               |
| `fonts`      | Nerd fonts, linked to `~/.local/share/fonts`                  |
| `git`        | Global git config                                             |
| `nvim`       | [Neovim config](nvim/.config/nvim)                            |
| `scripts`    | Custom tmux scripts, linked to `~/.local/bin`                 |
| `tmux`       | tmux config                                                   |
| `wallpapers` | Wallpapers, linked to `~/.config/wallpapers`                  |
| `zsh`        | zsh config, aliases, functions and completion                 |

## Prerequisites

Install these with your package manager:

- git, stow, neovim, tmux, zsh
- fzf, fd, ripgrep, tree, lazygit
- git-delta (optional): the git config uses it for diffs when installed, plain `less` otherwise
- xclip (tmux copies to the system clipboard with it)
- bash 4 or newer (the `tmn` script needs it)

## Install

Clone the repo to `~/.dotfiles`, since the zsh config expects it there.

See what stow would do, without changing anything:

```bash
cd ~/.dotfiles
stow -nv -t ~ */
```

Then link everything:

```bash
stow -t ~ */
```

- `-t ~` links into `$HOME`.
- `*/` means every folder in this repo.
- `-nv` simulates and prints what would happen.

To link a single folder:

```bash
stow -t ~ <folder_name>
```

### git identities

The git config reads the name and email from two files that are not tracked, one for `~/work` and one for `~/personal`:

```bash
git config -f ~/.config/git/identity-work user.name "..."
git config -f ~/.config/git/identity-work user.email "..."
git config -f ~/.config/git/identity-personal user.name "..."
git config -f ~/.config/git/identity-personal user.email "..."
```

### tmux plugins

Install [tpm](https://github.com/tmux-plugins/tpm), then press `Ctrl-Space` followed by `I` inside tmux:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

### nvim plugins

Open `nvim`. lazy.nvim installs the plugins at the pinned versions on first start. Use `:Lazy restore` to re-sync to `lazy-lock.json`.

### zsh

[antidote](https://github.com/mattmc3/antidote) installs itself and the zsh plugins listed in `.zsh_plugins.txt` the first time a shell starts. Run `antidote update` to update them. The prompt config (`.p10k.zsh`) is not tracked, so run `p10k configure` on a new machine.

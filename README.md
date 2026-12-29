# .dotfiles

My dotfiles for Linux and macOS, for backup and a consistent setup across machines. They are managed with [GNU stow](https://www.gnu.org/software/stow/).

>[!NOTE]
> The configurations are curated to fit my workflow and may not fit everyone else's.

## Layout

Every top-level folder is a stow package that mirrors `$HOME`.

| Package      | What it is                                                    |
| ------------ | ------------------------------------------------------------- |
| `alacritty`  | Terminal config                                               |
| `git`        | Global git config                                             |
| `nvim`       | [Neovim config](nvim/.config/nvim)                            |
| `scripts`    | Custom tmux scripts, linked to `~/.local/bin`                 |
| `tmux`       | tmux config                                                   |
| `wallpapers` | Wallpapers, linked to `~/.config/wallpapers`                  |
| `zsh`        | zsh config, aliases, functions and completion                 |
| `os-linux`   | Linux only: fonts, ssh-agent, xbps aliases, xclip, fcitx      |
| `os-darwin`  | macOS only: Homebrew PATH, pbcopy, Option keys, OrbStack      |

### OS-specific config

The shared files load an optional OS file when it exists, so each OS adds to them without editing them:

| Tool        | Shared file                | Loads                                   |
| ----------- | -------------------------- | --------------------------------------- |
| `zsh`       | `.zshenv`                  | `~/.config/zsh/os-env.zsh`              |
| `zsh`       | `.zshrc`                   | `~/.config/zsh/os.zsh`                  |
| `tmux`      | `tmux.conf`                | `~/.config/tmux/os.conf`                |
| `alacritty` | `alacritty.toml`           | `~/.config/alacritty/os.toml` (import)  |

A missing file is skipped, so a machine without an `os-*` package still works.

To add OS-specific config:

- **A setting in a shared tool:** put it in that OS's file, for example `os-linux/.config/tmux/os.conf`. Keep it out of the shared file.
- **A whole tool for one OS:** add it under `os-linux/` or `os-darwin/`, mirroring `$HOME`, for example `os-linux/.config/picom/picom.conf`.
- **A new OS:** create `os-<name>/` and add the name to the `case` in `install.sh`.
- **Alacritty:** values in `alacritty.toml` win over the import, so keep font and OS keybindings in `os.toml`, not in the shared file.

## Prerequisites

- `git`, `stow`, `zsh`, `neovim`, `tmux`, `fzf`, `fd`, `ripgrep`, `tree`, `lazygit`
- `git-delta` (optional): the git config uses it for diffs when installed, plain `less` otherwise
- bash 4 or newer, for the `tmn` script
- **Linux:** `xclip` for the tmux clipboard
- **macOS:** install with [Homebrew](https://brew.sh):

  ```bash
  brew install stow neovim tmux bash fzf fd ripgrep tree lazygit git-delta
  brew install --cask font-jetbrains-mono-nerd-font
  ```

  Alacritty is not installable from Homebrew anymore. Get it from the [releases page](https://github.com/alacritty/alacritty/releases).

## Install

Clone the repo to `~/.dotfiles`, since the zsh config expects it there.

See what would be linked, without changing anything:

```bash
cd ~/.dotfiles
./install.sh --dry-run
```

Then link everything:

```bash
./install.sh
```

The script stows the shared packages plus `os-linux` or `os-darwin`, depending on the machine. It is safe to run again.

To link a single package by hand: `stow -t ~ <package>`.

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

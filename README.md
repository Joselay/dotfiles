# dotfiles

Personal macOS configuration and bootstrap files.

This repository is public, so it intentionally excludes secrets, API keys, SSH private keys, browser sessions, app login state, and machine-specific private config.

## Included

- Homebrew package inventory in `Brewfile`
- Zsh config in `home/.zshrc` and `home/.zprofile`
- Git config in `home/.gitconfig`
- Ghostty config in `.config/ghostty`
- Neovim config in `.config/nvim`

Private local overrides should live outside this public repository:

- `~/.gitconfig.local` for Git identity and credential helpers
- `~/.zshrc.local` for machine-specific aliases, functions, and private paths

## Restore

On a fresh Mac:

```sh
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install gh
gh auth login
gh repo clone Joselay/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

The install script backs up existing files into `~/.dotfiles-backup/<timestamp>/` before creating symlinks.

## Update From This Mac

After changing local config:

```sh
cp ~/.zshrc home/.zshrc
cp ~/.zprofile home/.zprofile
cp ~/.gitconfig home/.gitconfig
rm -rf .config/nvim .config/ghostty
cp -R ~/.config/nvim .config/nvim
cp -R ~/.config/ghostty .config/ghostty
brew bundle dump --file=Brewfile --describe --force
git status
```

Before pushing, check for secrets:

```sh
rg -n "(token|secret|password|api[_-]?key|private[_-]?key|bearer|ghp_|gho_|sk-[A-Za-z0-9])"
```

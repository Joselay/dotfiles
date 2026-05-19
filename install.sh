#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
backup_dir="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

backup_created=false

ensure_backup_dir() {
  if [ "$backup_created" = false ]; then
    mkdir -p "$backup_dir"
    backup_created=true
  fi
}

link_path() {
  local source_path="$1"
  local target_path="$2"

  mkdir -p "$(dirname "$target_path")"

  if [ -L "$target_path" ] && [ "$(readlink "$target_path")" = "$source_path" ]; then
    printf 'Already linked: %s\n' "$target_path"
    return
  fi

  if [ -e "$target_path" ] || [ -L "$target_path" ]; then
    ensure_backup_dir
    local backup_path="$backup_dir/${target_path#$HOME/}"
    mkdir -p "$(dirname "$backup_path")"
    mv "$target_path" "$backup_path"
    printf 'Backed up: %s -> %s\n' "$target_path" "$backup_path"
  fi

  ln -s "$source_path" "$target_path"
  printf 'Linked: %s -> %s\n' "$target_path" "$source_path"
}

install_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    return
  fi

  printf 'Installing Homebrew...\n'
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
}

link_path "$repo_dir/home/.zshrc" "$HOME/.zshrc"
link_path "$repo_dir/home/.zprofile" "$HOME/.zprofile"
link_path "$repo_dir/home/.gitconfig" "$HOME/.gitconfig"
link_path "$repo_dir/.config/ghostty" "$HOME/.config/ghostty"
link_path "$repo_dir/.config/nvim" "$HOME/.config/nvim"

install_homebrew

if command -v brew >/dev/null 2>&1; then
  brew bundle --file "$repo_dir/Brewfile" --no-upgrade
else
  printf 'Homebrew is not available; skipped Brewfile install.\n' >&2
fi

if [ "$backup_created" = true ]; then
  printf 'Backups saved in: %s\n' "$backup_dir"
fi

[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$HOME/.codex/bin:$HOME/.local/bin:/opt/homebrew/opt/python@3.14/libexec/bin:$PATH"

# Preferred terminal editors
export EDITOR="nvim"
export VISUAL="nvim"

# Aliases
alias cdxy='codex'

[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

unalias ls 2>/dev/null || true

ls() {
  command -v eza >/dev/null 2>&1 || {
    command ls "$@"
    return
  }

  local has_long=0
  local arg

  for arg in "$@"; do
    [[ "$arg" == "--" ]] && break
    [[ "$arg" == "--long" ]] && has_long=1
    [[ "$arg" == -?* && "$arg" != --* && "$arg" == *l* ]] && has_long=1
  done

  if (( has_long )); then
    eza --icons=auto --group-directories-first --header --git --time-style=relative "$@"
  else
    eza --icons=auto --group-directories-first "$@"
  fi
}

# Completion
autoload -Uz colors compinit
colors
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Navigation
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

# Fuzzy finder
command -v fzf >/dev/null 2>&1 && [[ -t 0 && -t 1 ]] && source <(fzf --zsh)

# Directory environment
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"

# Tool versions
command -v mise >/dev/null 2>&1 && eval "$(mise activate zsh)"

# Prompt
command -v starship >/dev/null 2>&1 && [[ "${TERM:-}" != "dumb" ]] && eval "$(starship init zsh)"

# Zsh plugins
[[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

[[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

bindkey -e

# History search
autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# Word movement
bindkey '^[f' forward-word
bindkey '^[b' backward-word

# Better delete behavior
bindkey '^H' backward-delete-char
bindkey '^?' backward-delete-char

# Fallback to fzf-history-widget if atuin is missing
if ! command -v atuin >/dev/null && command -v fzf >/dev/null; then
  bindkey '^R' fzf-history-widget
fi

# Atuin
if command -v atuin >/dev/null; then
  bindkey '^r' atuin-search
fi

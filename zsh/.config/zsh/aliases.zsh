# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gdc='git diff --cached'
alias gb='git branch'
alias gco='git checkout'
alias gsw='git switch'
alias gr='git restore'
alias grs='git restore --staged'

# Bat
alias cat='bat --theme="Catppuccin Mocha" --style=plain'
alias b='bat --theme="Catppuccin Mocha"'

# Kubernetes
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kaf='kubectl apply -f'
alias kctx='kubectl config current-context'
alias kns='kubectl config set-context --current --namespace'

# Containers
alias d='docker'
alias dc='docker compose'
alias p='podman'

# Tools
alias gg='lazygit'
alias t='tmux new-session -A -s main'
alias v='nvim'
alias vim='nvim'

# Go
alias got='go test ./...'
alias gor='go run .'
alias gob='go build ./...'
alias gom='go mod tidy'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'

# eza
alias ls='eza --icons --group-directories-first'
alias l='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias lla='eza -lha --icons --group-directories-first'

# eza with git integration
alias lg='eza --long --git --icons --group-directories-first'
alias lga='eza -lha --git --icons --group-directories-first'

# eza with size sorting
alias lsize='eza -lh --sort=size --icons'
alias lbig='eza -lhS --icons'

# eza tree view
alias tree='eza --tree --icons'
alias tree2='eza --tree --level=2 --icons'
alias tree3='eza --tree --level=3 --icons'

# eza folders only
alias lsd='eza -D --icons'
alias lsdg='eza -D --git --icons'

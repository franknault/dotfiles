# Functions

# fuzzy enter into a subdirectory
zf() {
  local dir
  dir=$(
    fd . --type d --hidden --exclude .git . \
    | fzf --height=80% --reverse \
          --preview 'eza --tree --level=2 --icons --color=always {} | head -200'
  ) || return
  cd "$dir"
}

# fuzzy open a file in the editor
vf() {
  local file
  file=$(
    fd --type f --hidden --exclude .git . \
    | fzf --height=80% --reverse \
          --preview 'bat --style=numbers --color=always --line-range=:300 {}'
  ) || return
  ${EDITOR:-nvim} "$file"
} 

# fuzzy enter into a project
jp() {
  local dir
  dir=$(
    fd . "$HOME/projects" "$HOME/go/src" --type d --max-depth 2 2>/dev/null \
    | fzf --height=80% --reverse \
          --preview 'eza --tree --level=2 --icons --color=always {} | head -200'
  ) || return
  cd "$dir"
}

# fuzzy enter into a git project
jpg() {
  local dir

  dir=$(
    fd '^\.git$' "$HOME/projects" "$HOME/go/src" \
      --type d --hidden --max-depth 4 2>/dev/null \
      | sed 's|/\.git$||' \
      | fzf --height=80% --reverse \
          --preview 'eza --tree --level=2 --icons --git --color=always {} | head -200'
  ) || return

  cd "$dir" || return
}

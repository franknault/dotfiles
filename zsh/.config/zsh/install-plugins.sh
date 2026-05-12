#!/usr/bin/env bash
set -euo pipefail

PLUGIN_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins"
mkdir -p "$PLUGIN_DIR"

clone_or_update() {
  repo="$1"
  dest="$2"

  if [[ -d "$dest/.git" ]]; then
    git -C "$dest" pull --ff-only
  else
    git clone "$repo" "$dest"
  fi
}

clone_or_update https://github.com/zsh-users/zsh-autosuggestions \
  "$PLUGIN_DIR/zsh-autosuggestions"

clone_or_update https://github.com/zsh-users/zsh-syntax-highlighting \
  "$PLUGIN_DIR/zsh-syntax-highlighting"

clone_or_update https://github.com/zsh-users/zsh-completions \
  "$PLUGIN_DIR/zsh-completions"

clone_or_update https://github.com/Aloxaf/fzf-tab \
  "$PLUGIN_DIR/fzf-tab"

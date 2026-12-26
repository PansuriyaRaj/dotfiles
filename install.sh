#!/usr/bin/env bash
# Links each folder in config/ into ~/.config, and home/* into ~ with a dot in front.
# Safe to run again. Nothing is deleted. No sudo.
set -euo pipefail
shopt -s nullglob   # an empty or missing folder means nothing to link

repo=$(cd "$(dirname "$0")" && pwd)
backup=~/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)

link() {
  local src=$1 dest=$2
  if [ "$(readlink "$dest" || true)" = "$src" ]; then
    echo "ok      $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$backup"
    mv "$dest" "$backup/"
    echo "moved   the old $dest to $backup"
  fi
  ln -sT "$src" "$dest"
  echo "linked  $dest"
}

mkdir -p ~/.config
for src in "$repo"/config/*/; do src=${src%/}; link "$src" ~/.config/"$(basename "$src")"; done
for src in "$repo"/home/*;    do link "$src" ~/."$(basename "$src")"; done

# Apps rewrite this file, so it is copied, and only if you have none yet.
if [ ! -e ~/.config/mimeapps.list ]; then
  cp "$repo/config/mimeapps.list" ~/.config/
  echo "copied  ~/.config/mimeapps.list"
fi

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
for src in "$repo"/config/*/; do
  src=${src%/}
  app=$(basename "$src")
  case $app in pcmanfm|libfm) continue ;; esac   # copied below, not linked
  link "$src" ~/.config/"$app"
done
for src in "$repo"/home/*;    do link "$src" ~/."$(basename "$src")"; done

# Apps rewrite these all the time, so they are copied, and only if you have none yet.
for name in mimeapps.list pcmanfm libfm; do
  if [ ! -e ~/.config/"$name" ]; then
    cp -r "$repo/config/$name" ~/.config/
    echo "copied  ~/.config/$name"
  fi
done

# File manager bookmarks, made here because they need the full home path. Only if you have none yet.
bookmarks=~/.config/gtk-3.0/bookmarks
if [ ! -e "$bookmarks" ]; then
  mkdir -p ~/.config/gtk-3.0
  for name in Documents Downloads Music Pictures Videos Projects; do
    echo "file://$HOME/$name $name"
  done > "$bookmarks"
  echo "made    $bookmarks"
fi

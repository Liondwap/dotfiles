#!/usr/bin/env bash
# Зеркалит "живые" конфиги из $HOME в этот репозиторий, коммитит и пушит.
# Запускается вручную или из systemd-таймера dotfiles-sync.timer.
set -euo pipefail

REPO="$HOME/dotfiles"
SRC="$HOME/.config"

# Директории внутри .config, которые зеркалим целиком
dirs=(
  bspwm btop git hypr kanshi kitty mako nvim picom
  polybar rofi sxhkd waybar xdg-desktop-portal
)
# Отдельные файлы в .config
files=(
  QtProject.conf mimeapps.list user-dirs.dirs user-dirs.locale pavucontrol.ini
)
# Файлы в $HOME
homefiles=(
  .zshrc .zprofile .bashrc .bash_profile .bash_logout .gitconfig .xinitrc .fehbg
)

mkdir -p "$REPO/.config"

for rel in "${dirs[@]}"; do
  [ -d "$SRC/$rel" ] || continue
  mkdir -p "$REPO/.config/$(dirname "$rel")"
  rsync -a --delete "$SRC/$rel/" "$REPO/.config/$rel/"
done

# systemd/user: только реальные unit-файлы, без .wants-симлинков и симлинков на /usr/lib
if [ -d "$SRC/systemd/user" ]; then
  mkdir -p "$REPO/.config/systemd/user"
  rsync -a --delete --delete-excluded --no-links --exclude='*.wants/' \
    "$SRC/systemd/user/" "$REPO/.config/systemd/user/"
fi

for f in "${files[@]}"; do
  [ -e "$SRC/$f" ] && cp -a "$SRC/$f" "$REPO/.config/$f"
done

for f in "${homefiles[@]}"; do
  [ -e "$HOME/$f" ] && cp -a "$HOME/$f" "$REPO/$f"
done

cd "$REPO"
git add -A

if git diff --cached --quiet; then
  echo "dotfiles: изменений нет"
  exit 0
fi

git commit -q -m "sync: $(date '+%Y-%m-%d %H:%M:%S')"
git push -q origin HEAD
echo "dotfiles: синхронизировано"

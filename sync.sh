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

# systemd/user: копируем только наши юниты (остальное там — системные симлинки)
for f in dotfiles-sync.service dotfiles-sync.timer; do
  mkdir -p "$REPO/.config/systemd/user"
  [ -f "$SRC/systemd/user/$f" ] && cp -a "$SRC/systemd/user/$f" "$REPO/.config/systemd/user/$f"
done

for f in "${files[@]}"; do
  [ -e "$SRC/$f" ] && cp -a "$SRC/$f" "$REPO/.config/$f"
done

for f in "${homefiles[@]}"; do
  [ -e "$HOME/$f" ] && cp -a "$HOME/$f" "$REPO/$f"
done

cd "$REPO"
git add -A

# Коммитим, если есть изменения
if ! git diff --cached --quiet; then
  git commit -q -m "sync: $(date '+%Y-%m-%d %H:%M:%S')"
fi

# Пушим, если есть незапушенные коммиты (в т.ч. оставшиеся от упавшего push)
if git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
  ahead=$(git rev-list --count '@{u}..HEAD')
else
  ahead=$(git rev-list --count HEAD)  # upstream не настроен — отправим всё
fi

if [ "$ahead" -gt 0 ]; then
  git push -q origin HEAD
  echo "dotfiles: синхронизировано"
else
  echo "dotfiles: изменений нет"
fi

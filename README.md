# dotfiles

Мои конфиги (снимок). Лежат в `~/dotfiles`, зеркалят структуру `$HOME`.

## Содержимое

- `.config/` — конфиги приложений (bspwm, hypr, kitty, nvim, polybar, rofi, waybar, sxhkd, btop, picom, mako, kanshi, xdg-desktop-portal, …)
- `.zshrc`, `.zprofile`, `.bashrc`, `.bash_profile`, `.xinitrc`, `.fehbg`, `.gitconfig`

## Что НЕ включено

- Секреты: `gh/hosts.yml`, `spotdl/config.json`
- Данные/кэши приложений: браузеры, obsidian, vesktop, VPN и т.п.

## Установка

Скопировать нужное обратно в `$HOME`:

```sh
cp -a ~/dotfiles/.config/. ~/.config/
cp -a ~/dotfiles/.zshrc ~/dotfiles/.gitconfig ~/
```

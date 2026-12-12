#!/bin/bash
set -e

echo "1. Копирование конфигов Niri, Kitty и GTK (Nautilus)..."
mkdir -p ~/.config/niri ~/.config/kitty ~/.config/gtk-3.0 ~/.config/gtk-4.0

cp -r niri/* ~/.config/niri/
cp -r kitty/* ~/.config/kitty/
[ -f gtk/gtk-3.0/settings.ini ] && cp gtk/gtk-3.0/settings.ini ~/.config/gtk-3.0/
[ -f gtk/gtk-4.0/settings.ini ] && cp gtk/gtk-4.0/settings.ini ~/.config/gtk-4.0/

gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

echo "2. Установка новогодней темы SDDM (5:4)..."
THEME_DIR="/usr/share/sddm/themes/sddm-astronaut-theme"
if [ -d "$THEME_DIR" ]; then
    sudo cp sddm/Backgrounds/newyear.* "$THEME_DIR/Backgrounds/"
    sudo cp sddm/newyear.conf "$THEME_DIR/Themes/"
    sudo sed -i 's|^ConfigFile=.*|ConfigFile=Themes/newyear.conf|' "$THEME_DIR/metadata.desktop"
else
    echo "Внимание: пакет sddm-astronaut-theme не установлен, пропускаю SDDM."
fi

echo "Готово! Перезапусти Niri для применения всех настроек."

# 🎄 CachyOS New Year Dotfiles (5:4 / 1280×1024)

Зимняя новогодняя сборка оформления для **CachyOS** на базе Wayland-композитора **Niri**, адаптированная под классические квадратные мониторы **5:4 (1280×1024)** (без проблем масштабируется и под 16:9).

![Desktop Preview](screenshots/desktop.png)

## ✨ Что входит в сборку

* **Window Manager:** [Niri](https://github.com/YaLTeR/niri) — плавный скроллируемый тайлинг + живые видеообои (`mpvpaper`).
* **Display Manager:** [SDDM](https://github.com/sddm/sddm) (на базе модифицированной [sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme)) — анимированный новогодний фон, нативное разрешение `1280x1024`, панель входа смещена вправо, чтобы не перекрывать арт.
* **Terminal:** [Kitty](https://sw.kovidgoyal.net/kitty/) — настроенные шрифты, прозрачность и цветовая палитра в тон рабочего стола.
* **File Manager:** Nautilus (GTK3 / GTK4) — тёмная тема и единый стиль интерфейса.

![SDDM Preview](screenshots/sddm.png)

## 📦 Зависимости

Перед установкой убедись, что в системе установлены основные пакеты (для Arch / CachyOS):

```bash
sudo pacman -S niri kitty nautilus sddm mpvpaper qt6-multimedia-ffmpeg
paru -S sddm-astronaut-theme

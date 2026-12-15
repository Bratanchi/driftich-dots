# 🌌 driftich_dots

Динамический райс на базе **driftwm** (Wayland) с автоматической генерацией цветовых схем в реальном времени через **Matugen** под текущие обои.  
*Dynamic Wayland rice powered by **driftwm** and **Matugen** — live system-wide color generation synced to your wallpaper.*

![Desktop Preview](assets/first.png)

---

## ✨ Возможности / Features

- 🎨 **Полная синхронизация цветов / Full Matugen Sync:** при смене обоев автоматически перекрашиваются **Waybar**, **Rofi**, **Kitty**, **btop**, **Vim**, **Mako**, **GTK 3/4** и **Firefox + Reddit** (через `MatugenFox`).
- 🏝️ **Парящий Waybar / Floating Islands Waybar:** модульная панель с переключателем тем (`waybarmenu.sh`).
- 🚀 **Кастомные меню Rofi / Custom Rofi Menus:** лаунчер приложений, горизонтальный выбор обоев (`wallpapermenu.sh`), меню питания (`powermenu.sh`) и выбор тем панели.
- 🛠️ **Интерактивный установщик / Interactive Installer:** выбор языка (`RU`/`EN`), выбор ОС (`Arch/Manjaro` или `Debian`), автоустановка пакетов из `Packages/` и резервное копирование старых конфигов.

---

## 📸 Галерея / Gallery

| Waybar | Rofi Launcher |
| :---: | :---: |
| ![Waybar](assets/waybar.png) | ![Rofi](assets/rofi.png) |

| Wallpaper Switcher | Waybar Theme Switcher |
| :---: | :---: |
| ![Wallpapers](assets/wallpaper.png) | ![Waybar Menu](assets/waybarmenu.png) |

| Power Menu | Kitty + btop + Vim |
| :---: | :---: |
| ![Powermenu](assets/powermenu.png) | ![Kitty](assets/kitty.png) |

| Mako Notifications |
| :---: |
| ![Mako](assets/mako.png) |

---

## 🚀 Установка / Installation

```bash
git clone https://github.com/bratanchi/driftich_dots.git
cd driftich_dots
chmod +x install.sh
./install.sh
```

1. Выберите язык установки (**Русский** / **English**).
2. Выберите вашу систему (**Arch Linux / Manjaro** или **Debian**).
3. Скрипт автоматически сделает бэкап текущих конфигов в `~/.config_backup_*`, установит пакеты из `Packages/`, перенесёт конфиги в `~/.config/` и сгенерирует начальную палитру.

---

## 🦊 Настройка Firefox / Firefox Setup (MatugenFox)

Для живой перекраски браузера и Reddit установите расширение **[MatugenFox](https://mozilla.org)** и его нативный хост-скрипт, затем укажите в настройках аддона:
- **Colors CSS Path:** `~/.config/matugen/generated/firefox_websites.css`
- **Websites CSS Directory:** `~/.config/dusky_sites`

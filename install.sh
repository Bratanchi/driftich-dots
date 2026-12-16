#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"

# --- 1. ВЫБОР ЯЗЫКА ---
clear
echo "========================================"
echo "  Select language / Выберите язык:"
echo "  1) Русский"
echo "  2) English"
echo "========================================"
read -rp "Choice / Выбор [1-2]: " LANG_CHOICE

if [ "$LANG_CHOICE" = "1" ]; then
    MSG_OS_TITLE="Выберите вашу систему:"
    MSG_OS_1="1) Arch Linux / Manjaro"
    MSG_OS_2="2) Debian / Ubuntu"
    MSG_OS_PROMPT="Ваш выбор [1-2]: "
    MSG_INVALID="Неверный выбор. Выход."
    MSG_PKG="==> Установка системных пакетов..."
    MSG_AUR="==> Установка пакетов из AUR..."
    MSG_NO_AUR="[!] AUR-хелпер (paru/yay) не найден. Установите вручную:"
    MSG_DEB_NOTE="[!] Примечание для Debian: driftwm, matugen и awww нужно собрать вручную (через cargo/git), если они ещё не установлены."
    MSG_BACKUP="==> Создаю резервную копию старых конфигов в"
    MSG_COPY="==> Копирую новые конфигурации в ~/.config..."
    MSG_WALL="==> Копирую обои в ~/Pictures/Wallpapers..."
    MSG_MATUGEN="==> Генерирую начальную палитру Matugen..."
    MSG_DONE="==> Установка завершена! Перезапустите сессию driftwm."
else
    MSG_OS_TITLE="Select your operating system:"
    MSG_OS_1="1) Arch Linux / Manjaro"
    MSG_OS_2="2) Debian / Ubuntu"
    MSG_OS_PROMPT="Your choice [1-2]: "
    MSG_INVALID="Invalid choice. Exiting."
    MSG_PKG="==> Installing system packages..."
    MSG_AUR="==> Installing AUR packages..."
    MSG_NO_AUR="[!] AUR helper (paru/yay) not found. Please install manually:"
    MSG_DEB_NOTE="[!] Debian note: driftwm, matugen, and awww must be built manually (via cargo/git) if not installed yet."
    MSG_BACKUP="==> Backing up existing configs to"
    MSG_COPY="==> Copying new configurations to ~/.config..."
    MSG_WALL="==> Copying wallpapers to ~/Pictures/Wallpapers..."
    MSG_MATUGEN="==> Generating initial Matugen palette..."
    MSG_DONE="==> Installation complete! Please restart your driftwm session."
fi

# --- 2. ВЫБОР СИСТЕМЫ ---
echo ""
echo "========================================"
echo "  $MSG_OS_TITLE"
echo "  $MSG_OS_1"
echo "  $MSG_OS_2"
echo "========================================"
read -rp "$MSG_OS_PROMPT" OS_CHOICE

case "$OS_CHOICE" in
    1)
        echo ""
        echo "$MSG_PKG"
        if [ -f "$REPO_DIR/Packages/pacman.txt" ] && command -v pacman >/dev/null 2>&1; then
            mapfile -t PAC_PKGS < <(grep -vE '^\s*#|^\s*$' "$REPO_DIR/Packages/pacman.txt")
            [ ${#PAC_PKGS[@]} -gt 0 ] && sudo pacman -S --needed --noconfirm "${PAC_PKGS[@]}"
        fi

        echo "$MSG_AUR"
        if [ -f "$REPO_DIR/Packages/aur.txt" ]; then
            mapfile -t AUR_PKGS < <(grep -vE '^\s*#|^\s*$' "$REPO_DIR/Packages/aur.txt")
            if [ ${#AUR_PKGS[@]} -gt 0 ]; then
                if command -v paru >/dev/null 2>&1; then
                    paru -S --needed --noconfirm "${AUR_PKGS[@]}"
                elif command -v yay >/dev/null 2>&1; then
                    yay -S --needed --noconfirm "${AUR_PKGS[@]}"
                else
                    echo "$MSG_NO_AUR ${AUR_PKGS[*]}"
                fi
            fi
        fi
        ;;
    2)
        echo ""
        echo "$MSG_PKG"
        if [ -f "$REPO_DIR/Packages/debian.txt" ] && command -v apt >/dev/null 2>&1; then
            sudo apt update
            mapfile -t DEB_PKGS < <(grep -vE '^\s*#|^\s*$' "$REPO_DIR/Packages/debian.txt")
            [ ${#DEB_PKGS[@]} -gt 0 ] && sudo apt install -y "${DEB_PKGS[@]}"
        fi
        echo "$MSG_DEB_NOTE"
        ;;
    *)
        echo "$MSG_INVALID"
        exit 1
        ;;
esac

# --- 3. БЭКАП И КОПИРОВАНИЕ КОНФИГОВ ---
echo ""
echo "$MSG_BACKUP $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR"

CONFIG_DIRS=(
    driftwm
    waybar
    rofi
    matugen
    kitty
    btop
    mako
    fastfetch
    fish
    fuzzel
    hypr
    ranger
    dusky_sites
)

for dir in "${CONFIG_DIRS[@]}"; do
    if [ -d "$REPO_DIR/$dir" ]; then
        if [ -e "$HOME/.config/$dir" ]; then
            cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
            rm -rf "$HOME/.config/$dir"
        fi
        cp -r "$REPO_DIR/$dir" "$HOME/.config/"
    fi
done

if [ -f "$REPO_DIR/.vimrc" ]; then
    [ -f "$HOME/.vimrc" ] && cp "$HOME/.vimrc" "$BACKUP_DIR/"
    cp "$REPO_DIR/.vimrc" "$HOME/.vimrc"
fi

if [ -d "$REPO_DIR/Wallpapers" ]; then
    echo "$MSG_WALL"
    mkdir -p "$HOME/Pictures"
    cp -r "$REPO_DIR/Wallpapers" "$HOME/Pictures/"
fi

# Симлинки Waybar на тему MatugenX
if [ -d "$HOME/.config/waybar/MatugenX" ]; then
    ln -sf "$HOME/.config/waybar/MatugenX/config.jsonc" "$HOME/.config/waybar/config.jsonc"
    ln -sf "$HOME/.config/waybar/MatugenX/style.css" "$HOME/.config/waybar/style.css"
fi

# Права на выполнение скриптов
chmod +x "$HOME/.config/rofi/scripts/"*.sh 2>/dev/null || true
chmod +x "$HOME/.config/waybar/"*.sh 2>/dev/null || true

# Рабочие папки Matugen и Mako
mkdir -p "$HOME/.config/matugen/generated" "$HOME/.config/mako"

# Симлинк Firefox для MatugenFox (актуально для новых Arch/Manjaro)
if [ -d "$HOME/.config/mozilla" ] && [ ! -e "$HOME/.mozilla" ]; then
    ln -s "$HOME/.config/mozilla" "$HOME/.mozilla"
fi

# Первичная генерация цветов Matugen
if command -v matugen >/dev/null 2>&1; then
    WALL=$(find "$HOME/Pictures/Wallpapers" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | head -n 1)
    echo "$MSG_MATUGEN"
    if [ -n "$WALL" ]; then
        matugen image "$WALL" -t scheme-fidelity --source-color-index 0 || true
    else
        matugen color hex "#d79921" -t scheme-fidelity || true
    fi
fi

echo ""
echo "$MSG_DONE"

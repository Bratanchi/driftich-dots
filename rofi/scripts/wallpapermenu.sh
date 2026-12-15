#!/bin/bash

wallpaper_dir="$HOME/Pictures/Wallpapers"

selected_wallpaper=$(find "$wallpaper_dir" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.webp" \) -print0 | \
while IFS= read -r -d $'\0' file; do
    rel_path="${file#"$wallpaper_dir"/}"
    printf "%s\0icon\x1f%s\n" "$rel_path" "$file"
done | \
rofi -dmenu -i -p "wallpaper" -markup-rows -theme ~/.config/rofi/wallpaper-switcher.rasi)
if [[ -n "$selected_wallpaper" ]]; then
    full_path="$wallpaper_dir/$selected_wallpaper"
    awww img "$full_path" --transition-type=wipe --transition-fps=60
   setsid -f matugen image "$full_path" -t scheme-fidelity --source-color-index 0 >/dev/null 2>&1
fi


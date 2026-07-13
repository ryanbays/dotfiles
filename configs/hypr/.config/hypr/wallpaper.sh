#!/bin/bash
WALLPAPER_DIR="$HOME/wallpapers/walls"
THUMB_DIR="$HOME/.cache/wofi-wallpaper-thumbs"
THUMB_W=340
THUMB_H=210

mkdir -p "$THUMB_DIR"

# Builds/reuses a same-size crop-filled thumbnail for every wallpaper,
# then hands wofi "img:<thumb>:text:<filename>" so the grid is uniform
# while the original full-res file is what actually gets used.
menu() {
    find "${WALLPAPER_DIR}" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) | while read -r file; do
        name="$(basename "$file")"
        thumb="${THUMB_DIR}/${name}"

        # only regenerate if missing or the source is newer than the cached thumb
        if [ ! -f "$thumb" ] || [ "$file" -nt "$thumb" ]; then
            convert "$file[0]" \
                -resize "${THUMB_W}x${THUMB_H}^" \
                -gravity center \
                -extent "${THUMB_W}x${THUMB_H}" \
                "$thumb" 2>/dev/null
        fi

        echo "img:${thumb}:text:${name}"
    done
}

main() {
    choice=$(menu | wofi -c ~/.config/wofi/wallpaper -s ~/.config/wofi/style-wallpaper.css --show dmenu --prompt "Select Wallpaper:" -n)

    # pull the filename back out of "img:<thumb>:text:<name>" and resolve
    # it against the ORIGINAL wallpaper dir, not the thumbnail cache
    selected_name=$(echo "$choice" | sed -n 's/^img:.*:text:\(.*\)$/\1/p')
    [ -z "$selected_name" ] && exit 0
    selected_wallpaper="${WALLPAPER_DIR}/${selected_name}"

    awww img "$selected_wallpaper" --transition-type any --transition-fps 60 --transition-duration .5
    wal -i "$selected_wallpaper" -n
    swaync-client --reload-css
    cat ~/.cache/wal/colors-kitty.conf > ~/.config/kitty/current-theme.conf
    color1=$(awk 'match($0, /color2=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    color2=$(awk 'match($0, /color3=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    cava_config="$HOME/.config/cava/config"
    sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '$color1'/" $cava_config
    sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '$color2'/" $cava_config
    pkill -USR2 cava 2>/dev/null
    pkill waybar && waybar
    source ~/.cache/wal/colors.sh && cp -r $wallpaper ~/wallpapers/pywallpaper.jpg
}
main

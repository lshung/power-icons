#!/bin/bash

main() {
    declare_variables
    clean_icons_directory
    render_svg_files
}

declare_variables() {
    STROKE_COLOR="#fab387"
    STROKE_WIDTH="80"
    OPACITY="1"
    ROOT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
}

clean_icons_directory() {
    echo "Cleaning icons directory..."

    rm -rf "$ROOT_DIR"/icons/{*,.*}
}

render_svg_files() {
    echo "Rendering SVG files..."

    for file in "$ROOT_DIR"/templates/*; do
        render_svg_file "$file" "$ROOT_DIR/icons/$(basename "$file").svg"
    done
}

render_svg_file() {
    local input_file="$1"
    local output_file="$2"

    echo "Rendering '$(basename "$input_file")'..."

    cp "$input_file" "$output_file"
    sed -i 's/stroke="[^"]*"/stroke="'"$STROKE_COLOR"'"/g' "$output_file"
    sed -i 's/stroke-width="[^"]*"/stroke-width="'"$STROKE_WIDTH"'"/g' "$output_file"
    sed -i 's/opacity="[^"]*"/opacity="'"$OPACITY"'"/g' "$output_file"
}

main

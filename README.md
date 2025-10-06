# POWER ICONS

Minimal SVG icons for computer session management and power management, rendered from templates via a simple Bash script.

## Overview
- **Templates**: Raw SVG templates live in `templates/` with placeholder styling.
- **Renderer**: `render.sh` copies each template into `icons/` and rewrites style attributes.
- **Output**: Final icons are written to `icons/*.svg` with your chosen stroke color, width, and opacity.

## Requirements
- Linux with Bash
- Commands: `sed`, `cp`, `rm` (standard coreutils)

## Usage
```bash
git clone https://github.com/lshung/power-icons.git
cd power-icons
./render.sh
```
This will:
- Remove any existing files in `icons/`
- Copy each file in `templates/` to `icons/<name>.svg`
- Rewrite `stroke`, `stroke-width`, and `opacity` in the copied SVGs

## Configure styling
Edit the variables at the top of `render.sh` to change output styling:
```bash
STROKE_COLOR="#fab387"    # Hex (6-digit or 8-digit) or rgba()
STROKE_WIDTH="80"         # Integer
OPACITY="1"               # Float between 0 and 1
```

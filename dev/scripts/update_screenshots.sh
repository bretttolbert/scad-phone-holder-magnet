#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd "$script_dir/../.." && pwd)"
config_file="$script_dir/screenshots.conf"
output_dir="$project_root/screenshots"
image_width=1000
image_height=700

usage() {
    cat <<'EOF'
Usage: ./dev/scripts/update_screenshots.sh [options] [part ...]

Options:
  -c FILE  Screenshot config file (default: dev/scripts/screenshots.conf)
  -o DIR   Screenshot output directory (default: screenshots)
  -w NUM   Image width (default: 1000)
  -H NUM   Image height (default: 700)
EOF
}

while getopts "c:o:w:H:" opt; do
    case "$opt" in
        c) config_file="$OPTARG" ;;
        o) output_dir="$OPTARG" ;;
        w) image_width="$OPTARG" ;;
        H) image_height="$OPTARG" ;;
        *) usage; exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"

if ! command -v openscad >/dev/null 2>&1; then
    echo "OpenSCAD is not installed or is not on PATH." >&2
    exit 1
fi

if [[ ! -f "$config_file" ]]; then
    echo "Screenshot config not found: $config_file" >&2
    exit 1
fi

source "$config_file"
mkdir -p "$output_dir"

parts=(
    top_lid
    bottom_lid
    ring_base
    ring_disc_insert
    disc_plug
    textured_handle
    handle_adapter_metal
    handle_adapter_plastic
    thread_boss_thread
    layout
    assembled
    assembled_disc
)

if (($#)); then
    requested_parts=("$@")
    for requested_part in "${requested_parts[@]}"; do
        valid_part=false
        for part in "${parts[@]}"; do
            if [[ "$requested_part" == "$part" ]]; then
                valid_part=true
                break
            fi
        done
        if [[ "$valid_part" == false ]]; then
            echo "Unknown part: $requested_part" >&2
            exit 2
        fi
    done
    parts=("${requested_parts[@]}")
fi

cd "$project_root"

for part in "${parts[@]}"; do
    config_name="part_${part}"
    camera="${!config_name:-0,0,0,55,0,35,400}"
    output_file="$output_dir/$part.png"

    echo "Generating $output_file"
    openscad \
        --render \
        --camera="$camera" \
        --projection=p \
        --imgsize="$image_width,$image_height" \
        -o "$output_file" \
        -D"parts=[\"$part\"]" \
        src/scad/main.scad
done

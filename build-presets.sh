#!/bin/sh
# Rebuild the two distributable themes from one local wallpaper. No live hooks.
set -eu
image=$(realpath -- "${1:?Usage: ./build-presets.sh WALLPAPER}")
cd -- "$(dirname -- "$0")"
src=noctalia/templates/fcitx5-compact
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT

for mode in light dark; do
    set -- noctalia theme "$image" --scheme m3-tonal-spot --default-mode "$mode"
    for file in panel.svg selection.svg prev.svg next.svg theme.conf; do
        set -- "$@" -r "$src/$file:$work/$file"
    done
    "$@" >/dev/null
    case $mode in light) label=Light ;; dark) label=Dark ;; esac
    sed -i "/^Name=/s/\$/ $label/" "$work/theme.conf"
    sh "$src/render.sh" "$work" "themes/noctalia-compact-$mode"
done

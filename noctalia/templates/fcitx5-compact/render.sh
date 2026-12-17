#!/bin/sh
# Input: Noctalia-rendered SVGs and theme.conf. Output: a standalone Fcitx5 theme.
set -eu
src=${1:?missing rendered template directory}
dest=${2:?missing theme directory}
mkdir -p -- "$dest"
stage=$(mktemp -d "$dest/.render.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

# Some Qt clients have PNG support but no SVG image plugin.
for part in panel selection prev next; do
    rsvg-convert -o "$stage/$part.png" "$src/$part.svg"
done
cp -- "$src/theme.conf" "$stage/theme.conf"
# Client-side panels watch theme.conf, not the artwork. Move the config last.
mv -- "$stage"/*.png "$dest/"
mv -- "$stage/theme.conf" "$dest/"

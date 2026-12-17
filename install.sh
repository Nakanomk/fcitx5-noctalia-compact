#!/bin/sh
set -eu
cd -- "$(dirname -- "$0")"

usage() {
    echo 'Usage: ./install.sh [--noctalia]'
    echo 'Install light and dark themes, or install the Noctalia wallpaper integration instead.'
}

if [ "$#" -gt 1 ]; then usage >&2; exit 2; fi
case ${1-} in
    '')
        themes=${XDG_DATA_HOME:-$HOME/.local/share}/fcitx5/themes
        for name in noctalia-compact-dark noctalia-compact-light; do
            dest=$themes/$name
            mkdir -p -- "$dest"
            install -m 644 themes/"$name"/*.png "$dest/"
            install -m 644 themes/"$name"/theme.conf "$dest/"
        done
        echo "Installed Noctalia Compact Light and Dark in $themes."
        ;;
    --noctalia)
        command -v rsvg-convert >/dev/null || { echo 'Install rsvg-convert (librsvg) first.' >&2; exit 1; }
        config=${XDG_CONFIG_HOME:-$HOME/.config}/noctalia
        dest=$config/templates/fcitx5-compact
        mkdir -p -- "$dest"
        install -m 644 noctalia/templates/fcitx5-compact/* "$dest/"
        # Noctalia watches *.toml. Register only after all source files exist.
        manifest=$(mktemp "$config/.fcitx5-compact.XXXXXX")
        trap 'rm -f -- "$manifest"' EXIT
        install -m 644 noctalia/fcitx5-compact.toml "$manifest"
        mv -- "$manifest" "$config/fcitx5-compact.toml"
        echo 'Installed Noctalia Compact. Disable the stock Fcitx5 community template in Noctalia.'
        ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
esac
echo 'In Fcitx 5 → Addons → Classic User Interface, select your theme and uncheck Vertical Candidate List.'

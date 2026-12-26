#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
mkdir -p dotconfig home dotcodex/skills

for folder in containers dunst hypr nvim vicinae waybar wezterm xdg-desktop-portal; do
    source_dir="$HOME/.config/$folder"
    [[ -d "$source_dir" ]] || continue
    if [[ "$folder" == containers ]]; then
        mkdir -p dotconfig/containers/systemd
        for file in "$source_dir"/systemd/*.container; do
            [[ -f "$file" ]] || continue
            cp -a "$file" dotconfig/containers/systemd/
        done
    else
        cp -a "$source_dir" dotconfig/
    fi
done

for file in ~/.zprofile ~/.zshrc ~/.homebrew; do
    [[ -e "$file" ]] || continue
    cp -a "$file" home/
done

if [[ -f ~/.codex/AGENTS.md ]]; then
    cp ~/.codex/AGENTS.md dotcodex/
fi
for skill in ~/.codex/skills/*; do
    [[ -d "$skill" ]] || continue
    cp -a "$skill" dotcodex/skills/
done

if command -v pacman >/dev/null; then
    package_list=$(mktemp ./packages.txt.XXXXXX)
    trap 'rm -f "$package_list"' EXIT
    pacman -Qq > "$package_list"
    mv "$package_list" packages.txt
fi

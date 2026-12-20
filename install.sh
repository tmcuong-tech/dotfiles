#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/.config"
TARGET_DIR="$HOME/.config"

if [[ ! -d "$SOURCE_DIR" ]]; then
    printf 'Error: configuration directory not found: %s\n' "$SOURCE_DIR" >&2
    exit 1
fi

mkdir -p -- "$TARGET_DIR"

make_backup_path() {
    local name="$1" stamp backup

    stamp="$(date +'%d_%m_%Y_%H_%M_%S')"
    backup="$TARGET_DIR/${name}_${stamp}.bak"
    while [[ -e "$backup" || -L "$backup" ]]; do
        sleep 1
        stamp="$(date +'%d_%m_%Y_%H_%M_%S')"
        backup="$TARGET_DIR/${name}_${stamp}.bak"
    done
    printf '%s\n' "$backup"
}

copied=0
backed_up=0
while IFS= read -r -d '' source_path; do
    name="${source_path##*/}"
    target_path="$TARGET_DIR/$name"

    if [[ -e "$target_path" || -L "$target_path" ]]; then
        backup_path="$(make_backup_path "$name")"
        cp -a -- "$target_path" "$backup_path"
        rm -rf -- "$target_path"
        printf 'Backed up: %s\n' "$backup_path"
        ((backed_up += 1))
    fi

    cp -a -- "$source_path" "$target_path"
    printf 'Installed: %s\n' "$target_path"
    ((copied += 1))
done < <(find "$SOURCE_DIR" -mindepth 1 -maxdepth 1 -print0 | sort -z)

clockwork_installer="$SOURCE_DIR/clockwork/install.sh"
if [[ -f "$clockwork_installer" ]]; then
    printf '\nInstalling the Orbital SDDM theme...\n'
    bash "$clockwork_installer" --apply
else
    printf '\nWarning: Orbital SDDM installer not found; skipping the login theme.\n' >&2
fi

printf '\nInstallation completed successfully (%d items installed, %d items backed up).\n' "$copied" "$backed_up"
printf 'Please reboot your computer to fully apply the configuration.\n'

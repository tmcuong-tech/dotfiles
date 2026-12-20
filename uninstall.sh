#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/.config"
TARGET_DIR="$HOME/.config"

if [[ ! -d "$SOURCE_DIR" ]]; then
    printf 'Error: configuration directory not found: %s\n' "$SOURCE_DIR" >&2
    exit 1
fi

if [[ ! -d "$TARGET_DIR" ]]; then
    printf '%s was not found; there are no configurations to uninstall.\n' "$TARGET_DIR"
fi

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

latest_backup() {
    local name="$1" current_backup="$2" candidate modified latest_path='' latest_modified=-1
    local -a backups=()

    shopt -s nullglob
    backups=("$TARGET_DIR/${name}_"??_??_????_??_??_??.bak)
    shopt -u nullglob

    for candidate in "${backups[@]}"; do
        [[ "$candidate" == "$current_backup" ]] && continue
        modified="$(stat -c '%Y' -- "$candidate")"
        if (( modified > latest_modified )); then
            latest_modified="$modified"
            latest_path="$candidate"
        fi
    done

    printf '%s\n' "$latest_path"
}

removed=0
restored=0
backed_up=0
while IFS= read -r -d '' source_path; do
    name="${source_path##*/}"
    target_path="$TARGET_DIR/$name"
    [[ -e "$target_path" || -L "$target_path" ]] || continue

    # Save the current version before removing it, so uninstall is reversible.
    current_backup="$(make_backup_path "$name")"
    cp -a -- "$target_path" "$current_backup"
    rm -rf -- "$target_path"
    printf 'Removed configuration and backed up the current version: %s\n' "$current_backup"
    ((removed += 1))
    ((backed_up += 1))

    previous_backup="$(latest_backup "$name" "$current_backup")"
    if [[ -n "$previous_backup" ]]; then
        cp -a -- "$previous_backup" "$target_path"
        printf 'Restored: %s\n' "$target_path"
        ((restored += 1))
    fi
done < <(find "$SOURCE_DIR" -mindepth 1 -maxdepth 1 -print0 | sort -z)

clockwork_uninstaller="$SOURCE_DIR/clockwork/uninstall.sh"
if [[ -f "$clockwork_uninstaller" ]]; then
    printf '\nUninstalling the Orbital SDDM theme...\n'
    bash "$clockwork_uninstaller" --yes
else
    printf '\nWarning: Orbital SDDM uninstaller not found; skipping the login theme.\n' >&2
fi

printf '\nUninstallation completed (%d items removed, %d backups created, %d items restored).\n' \
    "$removed" "$backed_up" "$restored"
printf 'Please reboot your computer to fully apply the changes.\n'

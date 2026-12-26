#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_NAME="$(basename -- "$0")"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/.config"
TARGET_DIR="$HOME/.config"
TIDE_MANIFEST="/var/lib/tide-island/install-manifest.txt"

# Entries in .config/ that are managed by dedicated installers/uninstallers.
SKIP_CONFIG_NAMES=("qml" "clockwork")

SKIP_TIDE=0
SKIP_SDDM=0
ASSUME_YES=0
DRY_RUN=0

usage() {
    cat <<EOF
Usage: $SCRIPT_NAME [options]

Back up and remove installed dotfiles from ~/.config/ (restoring the latest
matching timestamped backup when available), uninstall the source-installed
Tide Island (.config/qml), and remove the Orbital SDDM theme (.config/clockwork).

Options:
  --skip-tide       Skip uninstalling Tide Island.
  --skip-sddm       Skip uninstalling the Orbital SDDM theme.
  -n, --dry-run     Print actions without modifying the system.
  -y, --yes         Do not ask for confirmation where supported.
  -h, --help        Show this help.
EOF
}

parse_args() {
    while (($#)); do
        case "$1" in
            --skip-tide)
                SKIP_TIDE=1
                ;;
            --skip-sddm)
                SKIP_SDDM=1
                ;;
            -n|--dry-run)
                DRY_RUN=1
                ;;
            -y|--yes)
                ASSUME_YES=1
                ;;
            -h|--help)
                usage
                exit 0
                ;;
            *)
                printf 'Error: unknown option: %s\n' "$1" >&2
                usage >&2
                exit 1
                ;;
        esac
        shift
    done
}

should_skip_config() {
    local name="$1" skipped
    for skipped in "${SKIP_CONFIG_NAMES[@]}"; do
        [[ "$name" == "$skipped" ]] && return 0
    done
    return 1
}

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

uninstall_dotfiles() {
    removed=0
    restored=0
    backed_up=0

    if [[ ! -d "$TARGET_DIR" ]]; then
        printf '%s was not found; no user configurations to uninstall.\n' "$TARGET_DIR"
        return
    fi

    while IFS= read -r -d '' source_path; do
        local name="${source_path##*/}"
        if should_skip_config "$name"; then
            continue
        fi

        local target_path="$TARGET_DIR/$name"
        [[ -e "$target_path" || -L "$target_path" ]] || continue

        if ((DRY_RUN)); then
            printf '[dry-run] Would back up and remove: %s\n' "$target_path"
            local previous_backup
            previous_backup="$(latest_backup "$name" "")"
            if [[ -n "$previous_backup" ]]; then
                printf '[dry-run] Would restore from: %s\n' "$previous_backup"
                ((restored += 1))
            fi
            ((removed += 1))
            ((backed_up += 1))
            continue
        fi

        # Save the current version before removing it, so uninstall is reversible.
        local current_backup
        current_backup="$(make_backup_path "$name")"
        cp -a -- "$target_path" "$current_backup"
        rm -rf -- "$target_path"
        printf 'Removed configuration and backed up the current version: %s\n' "$current_backup"
        ((removed += 1))
        ((backed_up += 1))

        local previous_backup
        previous_backup="$(latest_backup "$name" "$current_backup")"
        if [[ -n "$previous_backup" ]]; then
            cp -a -- "$previous_backup" "$target_path"
            printf 'Restored: %s\n' "$target_path"
            ((restored += 1))
        fi
    done < <(find "$SOURCE_DIR" -mindepth 1 -maxdepth 1 -print0 | sort -z)
}

uninstall_tide_island() {
    local tide_installer="$SOURCE_DIR/qml/install.sh"
    if ((SKIP_TIDE)); then
        printf '\nSkipping Tide Island uninstallation (--skip-tide).\n'
        return
    fi
    if [[ ! -f "$tide_installer" ]]; then
        printf '\nWarning: Tide Island installer not found at %s; skipping.\n' "$tide_installer" >&2
        return
    fi
    if [[ ! -f "$TIDE_MANIFEST" ]]; then
        printf '\nNo source-installed Tide Island manifest found at %s; skipping.\n' "$TIDE_MANIFEST"
        if command -v pacman >/dev/null 2>&1 && pacman -Q tide-island >/dev/null 2>&1; then
            printf 'Tide Island appears to be installed via pacman/AUR; remove it with your package manager if desired.\n'
        fi
        return
    fi

    local -a args=("--uninstall")
    if ((ASSUME_YES)); then
        args+=("--yes")
    fi
    if ((DRY_RUN)); then
        args+=("--dry-run")
    fi

    printf '\nUninstalling Tide Island (.config/qml)...\n'
    bash "$tide_installer" "${args[@]}"
}

uninstall_sddm_theme() {
    local clockwork_uninstaller="$SOURCE_DIR/clockwork/uninstall.sh"
    if ((SKIP_SDDM)); then
        printf '\nSkipping Orbital SDDM theme uninstallation (--skip-sddm).\n'
        return
    fi
    if [[ ! -f "$clockwork_uninstaller" ]]; then
        printf '\nWarning: Orbital SDDM uninstaller not found at %s; skipping.\n' "$clockwork_uninstaller" >&2
        return
    fi

    if ((DRY_RUN)); then
        printf '\n[dry-run] Would run: bash %q --yes\n' "$clockwork_uninstaller"
        return
    fi

    printf '\nUninstalling the Orbital SDDM theme...\n'
    bash "$clockwork_uninstaller" --yes
}

main() {
    parse_args "$@"

    if [[ ! -d "$SOURCE_DIR" ]]; then
        printf 'Error: configuration directory not found: %s\n' "$SOURCE_DIR" >&2
        exit 1
    fi

    if ((EUID == 0 && !DRY_RUN && !SKIP_TIDE)) && [[ -f "$TIDE_MANIFEST" ]]; then
        printf 'Error: run this uninstaller as your regular desktop user, not as root.\n' >&2
        exit 1
    fi

    uninstall_dotfiles
    uninstall_tide_island
    uninstall_sddm_theme

    if ((DRY_RUN)); then
        printf '\nDry run completed (%d items would be removed, %d backups would be created, %d items would be restored).\n' \
            "$removed" "$backed_up" "$restored"
    else
        printf '\nUninstallation completed (%d items removed, %d backups created, %d items restored).\n' \
            "$removed" "$backed_up" "$restored"
        printf 'Please log out or reboot to fully apply the changes.\n'
    fi
}

main "$@"

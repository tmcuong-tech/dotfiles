#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_NAME="$(basename -- "$0")"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/.config"
TARGET_DIR="$HOME/.config"

# Entries in .config/ that are built/installed to system paths instead of ~/.config/.
SKIP_CONFIG_NAMES=("qml" "clockwork")

SKIP_TIDE=0
SKIP_SDDM=0
SKIP_DEPS=0
FORCE_TIDE=0
ASSUME_YES=0
DRY_RUN=0

usage() {
    cat <<EOF
Usage: $SCRIPT_NAME [options]

Install dotfiles from .config/ into ~/.config/ (with timestamped backups),
build and install Tide Island (.config/qml) to /usr, and install the Orbital
SDDM theme (.config/clockwork).

Run this script as your regular desktop user; sub-installers request sudo
when needed.

Options:
  --skip-tide       Skip building/installing Tide Island.
  --skip-sddm       Skip installing the Orbital SDDM theme.
  --skip-deps       Skip distro dependency installation in the Tide Island installer.
                    (Automatically enabled on Arch-based distributions.)
  --force-tide      Pass --force to the Tide Island installer (overwrite package conflicts).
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
            --skip-deps)
                SKIP_DEPS=1
                ;;
            --force-tide)
                FORCE_TIDE=1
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

is_arch_like() {
    [[ -r /etc/os-release ]] || return 1
    local ID="" ID_LIKE=""
    # shellcheck disable=SC1091
    source /etc/os-release
    ID="${ID,,}"
    ID_LIKE=" ${ID_LIKE,,} "
    case "$ID" in
        arch|endeavouros|manjaro|cachyos|garuda)
            return 0
            ;;
    esac
    [[ "$ID_LIKE" == *" arch "* ]]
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

install_dotfiles() {
    if ((DRY_RUN)); then
        printf '[dry-run] Would ensure %s exists\n' "$TARGET_DIR"
    else
        mkdir -p -- "$TARGET_DIR"
    fi

    copied=0
    backed_up=0
    while IFS= read -r -d '' source_path; do
        local name="${source_path##*/}"
        if should_skip_config "$name"; then
            continue
        fi

        local target_path="$TARGET_DIR/$name"

        if ((DRY_RUN)); then
            if [[ -e "$target_path" || -L "$target_path" ]]; then
                printf '[dry-run] Would back up: %s -> %s/<name>_<timestamp>.bak\n' "$target_path" "$TARGET_DIR"
                ((backed_up += 1))
            fi
            printf '[dry-run] Would install: %s -> %s\n' "$source_path" "$target_path"
            ((copied += 1))
            continue
        fi

        local backup_path=""
        if [[ -e "$target_path" || -L "$target_path" ]]; then
            backup_path="$(make_backup_path "$name")"
            cp -a -- "$target_path" "$backup_path"
            rm -rf -- "$target_path"
            printf 'Backed up: %s\n' "$backup_path"
            ((backed_up += 1))
        fi

        cp -a -- "$source_path" "$target_path"

        # Preserve machine-local Hyprland overrides (~/.config/hypr/custom/).
        if [[ "$name" == "hypr" && -n "$backup_path" && -d "$backup_path/custom" && ! -e "$target_path/custom" ]]; then
            cp -a -- "$backup_path/custom" "$target_path/custom"
            printf 'Preserved local overrides: %s/custom\n' "$target_path"
        fi

        printf 'Installed: %s\n' "$target_path"
        ((copied += 1))
    done < <(find "$SOURCE_DIR" -mindepth 1 -maxdepth 1 -print0 | sort -z)
}

install_tide_island() {
    local tide_installer="$SOURCE_DIR/qml/install.sh"
    if ((SKIP_TIDE)); then
        printf '\nSkipping Tide Island installation (--skip-tide).\n'
        return
    fi
    if [[ ! -f "$tide_installer" ]]; then
        printf '\nWarning: Tide Island installer not found at %s; skipping.\n' "$tide_installer" >&2
        return
    fi

    # On Arch-based distros, .config/qml/install.sh expects dependencies from pacman/AUR.
    local -a args=("--no-service")
    if ((SKIP_DEPS)) || is_arch_like; then
        args+=("--skip-deps")
    fi
    if ((FORCE_TIDE)); then
        args+=("--force")
    fi
    if ((ASSUME_YES)); then
        args+=("--yes")
    fi
    if ((DRY_RUN)); then
        args+=("--dry-run")
    fi

    if ((!FORCE_TIDE && !DRY_RUN)) && command -v pacman >/dev/null 2>&1 && pacman -Q tide-island >/dev/null 2>&1; then
        printf '\nTide Island is already installed via pacman/AUR; skipping source install.\n'
        printf 'Use --force-tide to overwrite it with the version in .config/qml.\n'
        return
    fi

    printf '\nInstalling Tide Island (.config/qml)...\n'
    bash "$tide_installer" "${args[@]}"

    if ((!DRY_RUN)) && command -v systemctl >/dev/null 2>&1 \
        && systemctl --user is-enabled --quiet tide-island.service 2>/dev/null; then
        printf '\nNote: tide-island.service is currently enabled.\n'
        printf 'Hyprland autostart.lua launches tide-island directly; disable the service to avoid starting it twice:\n'
        printf '  systemctl --user disable --now tide-island.service\n'
    fi
}

install_sddm_theme() {
    local clockwork_installer="$SOURCE_DIR/clockwork/install.sh"
    if ((SKIP_SDDM)); then
        printf '\nSkipping Orbital SDDM theme installation (--skip-sddm).\n'
        return
    fi
    if [[ ! -f "$clockwork_installer" ]]; then
        printf '\nWarning: Orbital SDDM installer not found at %s; skipping.\n' "$clockwork_installer" >&2
        return
    fi

    if ((DRY_RUN)); then
        printf '\n[dry-run] Would run: bash %q --apply\n' "$clockwork_installer"
        return
    fi

    printf '\nInstalling the Orbital SDDM theme...\n'
    bash "$clockwork_installer" --apply
}

main() {
    parse_args "$@"

    if [[ ! -d "$SOURCE_DIR" ]]; then
        printf 'Error: configuration directory not found: %s\n' "$SOURCE_DIR" >&2
        exit 1
    fi

    if ((EUID == 0 && !DRY_RUN && !SKIP_TIDE)); then
        printf 'Error: run this installer as your regular desktop user, not as root.\n' >&2
        exit 1
    fi

    install_dotfiles
    install_tide_island
    install_sddm_theme

    if ((DRY_RUN)); then
        printf '\nDry run completed (%d items would be installed, %d items would be backed up).\n' "$copied" "$backed_up"
    else
        printf '\nInstallation completed successfully (%d items installed, %d items backed up).\n' "$copied" "$backed_up"
        printf 'Please log out or reboot to fully apply the configuration.\n'
    fi
}

main "$@"

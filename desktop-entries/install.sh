#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SELF="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"

BIN_DIR="${HOME}/.local/bin"
APPS_DIR="${HOME}/.local/share/applications"

DRY_RUN=false
for arg in "$@"; do
    case "$arg" in
        -n|--dry-run)
            DRY_RUN=true
            ;;
        -h|--help)
            cat <<EOF
Usage: $(basename "$0") [--dry-run|-n]

Recursively installs files from ${SCRIPT_DIR}:
  - Scripts (*.sh, *.py, excluding this script) -> symlinked into ${BIN_DIR}
  - Desktop entries (*.desktop)                  -> copied into ${APPS_DIR}
EOF
            exit 0
            ;;
        *)
            echo "Unknown option: $arg" >&2
            exit 1
            ;;
    esac
done

run() {
    if $DRY_RUN; then
        echo "[dry-run] $*"
    else
        "$@"
    fi
}

run mkdir -p "$BIN_DIR" "$APPS_DIR"

declare -A seen_scripts=()
declare -A seen_desktops=()

echo "==> Linking scripts -> ${BIN_DIR}"
while IFS= read -r -d '' src; do
    [[ "$src" == "$SELF" ]] && continue
    name="$(basename "$src")"

    if [[ -n "${seen_scripts[$name]:-}" ]]; then
        echo "  [WARN] duplicate script name '${name}': skipping ${src} (already saw ${seen_scripts[$name]})" >&2
        continue
    fi
    seen_scripts["$name"]="$src"

    if [[ ! -x "$src" ]]; then
        echo "  [chmod +x] ${src}"
        run chmod +x "$src"
    fi

    dest="${BIN_DIR}/${name}"
    if [[ -L "$dest" && "$(readlink -f "$dest")" == "$(readlink -f "$src")" ]]; then
        echo "  [ok] ${name}"
    else
        echo "  [link] ${name} -> ${src}"
        run ln -sf "$src" "$dest"
    fi
done < <(find "$SCRIPT_DIR" -type f \( -name '*.sh' -o -name '*.py' \) -print0 | sort -z)

echo "==> Copying desktop entries -> ${APPS_DIR}"
changed_desktop=false
while IFS= read -r -d '' src; do
    name="$(basename "$src")"

    if [[ -n "${seen_desktops[$name]:-}" ]]; then
        echo "  [WARN] duplicate desktop entry name '${name}': skipping ${src} (already saw ${seen_desktops[$name]})" >&2
        continue
    fi
    seen_desktops["$name"]="$src"

    dest="${APPS_DIR}/${name}"
    if [[ -f "$dest" && ! -L "$dest" ]] && cmp -s "$src" "$dest"; then
        echo "  [ok] ${name}"
    else
        if [[ -L "$dest" ]]; then
            echo "  [replace symlink -> copy] ${name}"
            run rm -f "$dest"
        else
            echo "  [copy] ${name}"
        fi
        run cp "$src" "$dest"
        changed_desktop=true
    fi
done < <(find "$SCRIPT_DIR" -type f -name '*.desktop' -print0 | sort -z)

if $changed_desktop && command -v update-desktop-database >/dev/null 2>&1; then
    echo "==> Updating desktop database"
    run update-desktop-database "$APPS_DIR"
fi

echo "Done."

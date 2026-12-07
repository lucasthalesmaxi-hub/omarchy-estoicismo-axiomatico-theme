#!/bin/bash
# Install the companion foot-cursor hook for Estoicismo Axiomático.
set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
src="$here/40-foot-cursor.sh"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/hooks/theme-set.d/40-foot-cursor.sh"

[[ -f $src ]] || { echo "Missing $src" >&2; exit 1; }

mkdir -p "${dest%/*}"
install -m 0755 "$src" "$dest"
"$dest" || true

printf 'Installed %s\n' "$dest"
printf 'The hook reapplies the active theme cursor after each theme switch.\n'

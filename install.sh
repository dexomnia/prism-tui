#!/usr/bin/env bash
# Install prism-tui into ~/.local/bin (or $PREFIX/bin).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${PREFIX:-$HOME/.local/bin}"

mkdir -p "$DEST"
install -m 755 "$ROOT/prism-tui" "$DEST/prism-tui"
echo "installed: $DEST/prism-tui"

missing=0
for c in fzf gum python3 prismlauncher; do
  if ! command -v "$c" >/dev/null 2>&1; then
    echo "warning: missing command: $c" >&2
    missing=1
  fi
done
if [ "$missing" -eq 1 ]; then
  echo "prism-tui needs fzf, gum, python3 and Prism Launcher (prismlauncher) to work." >&2
  exit 1
fi
echo "ok: prism-tui $(sed -n 's/^VERSION="\(.*\)"$/\1/p' "$ROOT/prism-tui")"

#!/usr/bin/env bash
# Install the Coffee House theme for Omarchy.
# Usage: ./install.sh [--no-apply]

set -euo pipefail

SLUG="coffee-house"
TITLE="Coffee House"
SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.config/omarchy/themes/$SLUG"
APPLY=1

for arg in "$@"; do
  case "$arg" in
    --no-apply)
      APPLY=0
      ;;
    -h|--help)
      cat <<EOF
Install the $TITLE theme for Omarchy.

Usage: ./install.sh [options]

Options:
  --no-apply   Copy the theme but do not switch to it
  -h, --help   Show this help

The theme is installed to \$HOME/.config/omarchy/themes/$SLUG.
EOF
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (try --help)" >&2
      exit 2
      ;;
  esac
done

if [[ ! -f "$SRC/colors.toml" || ! -d "$SRC/backgrounds" ]]; then
  echo "Error: colors.toml or backgrounds/ not found next to this script." >&2
  echo "Run the script from inside the theme folder." >&2
  exit 1
fi

if ! command -v omarchy >/dev/null 2>&1; then
  echo "Error: Omarchy is not installed ('omarchy' command not found)." >&2
  exit 1
fi

if [[ "$(realpath -- "$SRC")" != "$(realpath -m -- "$DEST")" ]]; then
  mkdir -p "$DEST"
  cp -f "$SRC/colors.toml" "$DEST/colors.toml"
  rm -rf "$DEST/backgrounds"
  cp -r "$SRC/backgrounds" "$DEST/backgrounds"
fi

echo "Installed $TITLE to $DEST"

if [[ $APPLY -eq 1 ]]; then
  omarchy theme set "$TITLE"
  echo "Applied theme: $TITLE"
fi

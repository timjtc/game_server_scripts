#!/usr/bin/env bash
set -euo pipefail

# CHANGE THIS if needed
MODS_DIR="/home/timothyjtc/srv/zomboid/server-files/steamapps/workshop/content/108600"

if [ ! -d "$MODS_DIR" ]; then
  echo "ERROR: Mods directory not found: $MODS_DIR"
  exit 1
fi

echo "Creating lowercase symlinks under:"
echo "  $MODS_DIR"
echo

# Depth-first so children exist before parent links are needed
find "$MODS_DIR" -depth | while IFS= read -r path; do
  dir="$(dirname "$path")"
  base="$(basename "$path")"
  lower="$(printf '%s' "$base" | tr '[:upper:]' '[:lower:]')"

  # Skip if already lowercase or same name
  [ "$base" = "$lower" ] && continue

  link="$dir/$lower"

  # Skip if link or file already exists
  if [ -e "$link" ]; then
    continue
  fi

  echo "LINK: $link -> $base"
  ln -s "$base" "$link"
done

echo
echo "Done."

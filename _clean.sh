#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

remove_path() {
  local target="$1"

  if [ -e "$target" ]; then
    echo "remove ${target#$ROOT_DIR/}"
    rm -rf "$target"
  fi
}

for workspace_dir in "$ROOT_DIR" "$ROOT_DIR"/apps/* "$ROOT_DIR"/packages/*; do
  [ -d "$workspace_dir" ] && [ ! -L "$workspace_dir" ] || continue

  for name in node_modules .turbo .next dist build out coverage; do
    remove_path "$workspace_dir/$name"
  done
done

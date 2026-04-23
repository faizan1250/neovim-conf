#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
BACKUP_DIR="${TARGET_DIR}.backup.$(date +%Y%m%d_%H%M%S)"

if [ -L "$TARGET_DIR" ] && [ "$(readlink -f "$TARGET_DIR")" = "$REPO_DIR" ]; then
	echo "Neovim config is already linked to $REPO_DIR"
	exit 0
fi

if [ -e "$TARGET_DIR" ] || [ -L "$TARGET_DIR" ]; then
	mv "$TARGET_DIR" "$BACKUP_DIR"
	echo "Backed up existing config to $BACKUP_DIR"
fi

mkdir -p "$(dirname "$TARGET_DIR")"
ln -s "$REPO_DIR" "$TARGET_DIR"

echo "Linked $REPO_DIR -> $TARGET_DIR"
echo "Start Neovim and let lazy.nvim install plugins."

#!/usr/bin/env bash
# Move one raw file from inbox/ into its data folder. Never overwrites.
# Usage: bash .claude/tools/move.sh <src> <dest_dir> <new_name>
src="$1"; dir="$2"; name="$3"
[ -f "$src" ] || { echo "no such file: $src"; exit 1; }
mkdir -p "$dir"
[ -e "$dir/$name" ] && { echo "refused: $dir/$name already exists"; exit 1; }
mv "$src" "$dir/$name" && echo "moved $src -> $dir/$name"

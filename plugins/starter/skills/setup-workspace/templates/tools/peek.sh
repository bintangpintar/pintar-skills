#!/usr/bin/env bash
# Show column names, row count and up to 5 rows of a CSV, with long numbers and emails masked.
# Usage: bash .claude/tools/peek.sh <file.csv>
f="$1"; [ -f "$f" ] || { echo "no such file: $f"; exit 1; }
echo "columns: $(head -n 1 "$f")"
echo "rows: $(( $(wc -l < "$f") - 1 ))"
sed -n '2,6p' "$f" | perl -pe 's/[\w.+-]+@[\w-]+\.[\w.]+/***@***/g; s/(\d{6,})(\d{4})/("*" x length($1)).$2/ge'

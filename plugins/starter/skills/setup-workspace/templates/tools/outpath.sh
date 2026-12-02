#!/usr/bin/env bash
# Print the next free versioned output path.
# Usage: bash .claude/tools/outpath.sh <dir> <workflow> <entity> <YYYY-MM> <ext>
d="$1"; wf="$2"; ent="$3"; m="$4"; ext="$5"; mkdir -p "$d"; v=1
while [ -e "$d/${wf}_${ent}_${m}_v$(printf %02d $v).$ext" ]; do v=$((v+1)); done
echo "$d/${wf}_${ent}_${m}_v$(printf %02d $v).$ext"

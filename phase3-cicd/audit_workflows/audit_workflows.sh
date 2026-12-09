#!/bin/bash
set -euo pipefail

w_path=".github/workflows/"
if [ ! -d "$w_path" ]; then
        echo "[ERROR] Directory $w_path does not exist"
        exit 1
fi
error_count=0
while IFS= read -r file; do
        if ! grep -Eq '^permissions:([[:space:]]|$)' "$file"; then
                echo "[ERROR] $file missing top-level permissions"
                ((error_count += 1))
        fi
        if awk '
  /^[[:space:]]*(-[[:space:]]+)?run:[[:space:]]*([|>][-+]?)?[[:space:]]*$/ {
    match($0, /^[[:space:]]*/); in_run=1; run_indent=RLENGTH; next
  }
  in_run {
    if ($0 ~ /^[[:space:]]*$/) next
    match($0, /^[[:space:]]*/)
    if (RLENGTH <= run_indent) { in_run=0 }
    else if ($0 ~ /\$\{\{/) { found=1 }
  }
  /^[[:space:]]*(-[[:space:]]+)?run:.*\$\{\{/ { found=1 }
  END { exit (found ? 0 : 1) }
' "$file"; then
                echo "[ERROR] $file uses direct expantion in run"
                ((error_count += 1))
        fi
done < <(find "$w_path" -type f \( -iname "*.yml" -o -iname "*.yaml" \))
if [ "$error_count" -gt 0 ]; then
        exit 1
else
        exit 0
fi


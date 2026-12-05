#!/bin/bash
set -euo pipefail

w_path=".github/workflows/"
if [ ! -d "$w_path" ]; then
	echo "[ERROR] Directory $w_path does not exist"
	exit 1
fi
error_count=0
while IFS= read -r file; do
	if ! grep -q "actions/checkout" "$file"; then
		echo "[ERROR] $file missing actions/checkout"
		((error_count += 1))
	fi
	if grep -q $'\t' "$file"; then
		echo "[ERROR] $file include tab characters"
		((error_count += 1))
	fi
	if grep -Eq "uses:[[:space:]]*[^#]*@(main|master)([[:space:]]|$)" "$file"; then
		echo "[WARN] $file has an action pinned to main or master branch"
		((error_count += 1))
	fi
done < <(find "$w_path" -type f \( -iname "*.yml" -o -iname "*.yaml" \))
if [ "$error_count" -gt 0 ]; then
	exit 1
else
	exit 0
fi

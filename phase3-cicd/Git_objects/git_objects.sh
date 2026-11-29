#!/bin/bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
	echo "[ERROR] Git is not tracking your progress!"
	exit 1
else
	repo_root="$(git rev-parse --show-toplevel)" || exit 1
	cd "$repo_root" || exit
fi

head_sha="$(git cat-file -p HEAD | awk 'NR ==1 {print $2}')"

git ls-tree --format="%(objecttype) %(objectname) %(objectsize)" "$head_sha" | awk '$1 == "blob" {print $1, $2, $3 " bytes"}'


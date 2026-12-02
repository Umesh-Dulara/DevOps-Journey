#!/bin/bash
set -euo pipefail


if [[ ! -f "app.py" || ! -f "status.txt" ]]; then
	exit 1
fi


if ! python -m py_compile app.py > /dev/null 2>&1; then
	 exit 1
fi

if ! grep -q '^ok$' status.txt; then
	exit 1
fi

exit 0


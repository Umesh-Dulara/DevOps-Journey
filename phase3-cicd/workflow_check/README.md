This script scans every workflow in /.github/workflows for tab characters, missing actions/checkout or references an action pinned to @main or @master.
If any of the condition is true it exit with exit code one and print the what is missing in what file.

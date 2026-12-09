This script checks all the .yml or .yaml files in github/workflows/.
If any workflow has ommitted the permissions: or use direct variable expantion in run steps, the script flags it and exit with 1.

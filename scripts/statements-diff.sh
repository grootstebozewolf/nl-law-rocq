#!/bin/sh
# Refactor check: do all statements of <ref> still read the same now?
#   sh scripts/statements-diff.sh <ref>      (e.g. the Green commit, HEAD~1)
# Builds <ref> in a temporary detached worktree, prints its statements with
# the CURRENT scripts/statements.sh, does the same for the working tree
# (run `make` first), and diffs.  Statements that exist only in the working
# tree (new theorems) are ignored; a changed or removed statement fails.
# The worktree is removed afterwards; no branch is created or changed.
set -eu
ref=${1:?usage: statements-diff.sh <ref>}
work=$(mktemp -d)
tree="$work/tree"
cleanup() { git worktree remove --force "$tree" >/dev/null 2>&1 || true; rm -rf "$work"; }
trap cleanup EXIT
git worktree add -q --detach "$tree" "$ref"
cp scripts/statements.sh "$tree/scripts/statements.sh"
(cd "$tree" && make >/dev/null && sh scripts/statements.sh) > "$work/before.txt"
sh scripts/statements.sh > "$work/after.txt"
# One record per statement: a name line (not the "where" line Rocq prints
# before implicit arguments) joined with the lines that follow it.
rec() { awk '/^[A-Za-z_][A-Za-z0-9_]*$/ && $0 != "where" { if (r) print r; r=$0; next } { r = r " " $0 } END { if (r) print r }' "$1" | sort; }
rec "$work/before.txt" > "$work/b"
rec "$work/after.txt" > "$work/a"
missing=$(comm -23 "$work/b" "$work/a")
if [ -n "$missing" ]; then
  echo "statements-diff: changed or removed since $ref:"; printf '%s\n' "$missing"; exit 1
fi
echo "statements-diff: all $(wc -l < "$work/b") statements of $ref unchanged ($(wc -l < "$work/a") now)"

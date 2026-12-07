#!/bin/sh
# Print the statement of every Theorem/Lemma/Example/... in the files of
# _CoqProject, one per block, sorted by module.  Run after `make`.
# Use it to check that a refactor did not change any statement:
#   sh scripts/statements.sh > /tmp/after.txt   (and the same on the old commit)
#   diff /tmp/before.txt /tmp/after.txt
# All modules are imported, so names print unqualified where unambiguous: a
# definition that moves to another module but keeps its name gives no diff.
set -eu
ROCQ=${ROCQ:-rocq}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mods=$(sed -n 's#^theories/\(.*\)\.v$#\1#p' _CoqProject | grep -v '^Assumptions$')
f="$work/Statements.v"
{
  printf 'From NLLaw Require Import'; for m in $mods; do printf ' %s' "$m"; done; printf '.\n'
  printf 'Set Printing Width 100000.\n'
  for m in $mods; do
    grep -oE '^[[:space:]]*(Theorem|Lemma|Example|Corollary|Fact|Remark|Proposition)[[:space:]]+[A-Za-z0-9_]+' "theories/$m.v" \
      | awk -v m="$m" '{print "Check NLLaw." m "." $2 "."}'
  done
} > "$f"
"$ROCQ" compile -Q theories NLLaw "$f" 2>&1

#!/bin/sh
# Axiom audit.  Run after `make`.
#  0. Every theories/*.v is listed in _CoqProject (else it is not checked),
#     every docs/cycles write-up is linked from docs/cycles/README.md, and
#     no two modules declare the same name (scripts/unique-names.sh).
#  1. theories/Assumptions.v (the headline list): every `Print Assumptions`
#     must print "Closed under the global context".
#  2. Every Theorem/Lemma/Example/Corollary/Fact/Remark/Proposition in the
#     files of _CoqProject, found automatically: same check.
# Fails on any "Axioms:" output, or if the number of "Closed" lines differs
# from the number of `Print Assumptions` lines.  No fixed threshold.
set -eu
ROCQ=${ROCQ:-rocq}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

check() { # $1 = .v file with Print Assumptions lines, $2 = label
  out="$work/$2.out"
  "$ROCQ" compile -Q theories NLLaw "$1" > "$out" 2>&1 || { cat "$out"; echo "audit: $2 does not compile"; exit 1; }
  n=$(grep -c '^Print Assumptions' "$1" || true)
  c=$(grep -c 'Closed under the global context' "$out" || true)
  if grep -q '^Axioms:' "$out"; then
    grep -A5 '^Axioms:' "$out"; echo "audit: $2: axioms found"; exit 1
  fi
  if [ "$n" -eq 0 ] || [ "$c" -ne "$n" ]; then
    echo "audit: $2: $c closed out of $n Print Assumptions"; exit 1
  fi
  echo "audit: $2: $c/$n closed under the global context"
}

# 0. Every theories/*.v must be in _CoqProject; a file outside it is neither
#    built nor audited, so a proof there would go unchecked.
for v in theories/*.v; do
  grep -qx "$v" _CoqProject || { echo "audit: $v is not in _CoqProject"; exit 1; }
done

# 0b. Every cycle write-up docs/cycles/YYYY-*.md is linked from the index.
for d in docs/cycles/2*.md; do
  [ -e "$d" ] || continue
  grep -qF "($(basename "$d"))" docs/cycles/README.md || { echo "audit: $d is not in docs/cycles/README.md"; exit 1; }
done

# 0c. No two modules declare the same name (see scripts/unique-names.sh).
sh scripts/unique-names.sh

cp theories/Assumptions.v "$work/Headline.v"
check "$work/Headline.v" headline

mods=$(sed -n 's#^theories/\(.*\)\.v$#\1#p' _CoqProject | grep -v '^Assumptions$')
f="$work/AuditAll.v"
{
  printf 'From NLLaw Require'; for m in $mods; do printf ' %s' "$m"; done; printf '.\n'
  for m in $mods; do
    grep -oE '^[[:space:]]*(Theorem|Lemma|Example|Corollary|Fact|Remark|Proposition)[[:space:]]+[A-Za-z0-9_]+' "theories/$m.v" \
      | awk -v m="$m" '{print "Print Assumptions NLLaw." m "." $2 "."}'
  done
} > "$f"
check "$f" all

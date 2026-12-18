#!/bin/sh
# Name guard (run by scripts/audit.sh): no two modules of _CoqProject may
# declare the same top-level name (Definition, Fixpoint, Inductive, Record,
# its constructor "mkX" and its fields, Theorem, Lemma, ...).
# Why: scripts/statements.sh imports every module and prints names
# unqualified; when a later module shadows a name, the earlier module's
# statements print it qualified and statements-diff reports them as changed
# (cycle 11 hit this with Stand / onderdeel_a).  Names in
# scripts/unique-names.allow (one per line, "#" comments) are grandfathered.
set -eu
allow=scripts/unique-names.allow
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for f in $(sed -n 's#^\(theories/.*\.v\)$#\1#p' _CoqProject | grep -v '^theories/Assumptions\.v$'); do
  m=$(basename "$f" .v)
  awk -v m="$m" '
    match($0, /^[ \t]*(Definition|Fixpoint|Inductive|Record|Theorem|Lemma|Example|Corollary|Fact|Remark|Proposition|Ltac|Variant|CoInductive)[ \t]+[A-Za-z0-9_'"'"']+/) {
      n = split(substr($0, RSTART, RLENGTH), w, /[ \t]+/); print w[n], m
    }
    /^[ \t]*Record/ { inrec = 1 }
    inrec {
      line = $0
      if (match(line, /:=[ \t]*[A-Za-z0-9_]+[ \t]*\{/)) { c = substr(line, RSTART + 2, RLENGTH - 3); gsub(/[ \t]/, "", c); print c, m }
      sub(/\(\*.*\*\)/, "", line); sub(/^.*\{/, "", line)
      k = split(line, parts, ";")
      for (i = 1; i <= k; i++) if (match(parts[i], /^[ \t]*[A-Za-z_][A-Za-z0-9_]*[ \t]*:[^=]/)) {
        fld = substr(parts[i], RSTART, RLENGTH); sub(/[ \t]*:.*/, "", fld); gsub(/[ \t]/, "", fld); print fld, m
      }
      if ($0 ~ /\}/) inrec = 0
    }' "$f"
done | sort -u > "$work/names"
awk '{c[$1]++; m[$1] = m[$1] " " $2} END {for (k in c) if (c[k] > 1) print k ":" m[k]}' "$work/names" | sort > "$work/dups"
grep -v '^#' "$allow" | sed '/^$/d' | sort > "$work/allow"
new=$(cut -d: -f1 "$work/dups" | comm -23 - "$work/allow")
if [ -n "$new" ]; then
  echo "unique-names: declared in more than one module:"
  for n in $new; do grep "^$n:" "$work/dups"; done
  exit 1
fi
echo "unique-names: $(wc -l < "$work/names") names, no new duplicates ($(wc -l < "$work/allow") grandfathered)"

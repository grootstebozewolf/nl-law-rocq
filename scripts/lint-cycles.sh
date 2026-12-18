#!/bin/sh
# Run scripts/lint_amendment.py on every line of docs/cycles/lint.tsv.
# Fails if any proposed amendment cites a missing article/lid or its anchor
# words are not verbatim (exactly once) in the official XML.  An optional
# sixth column names a cited onderdeel inside the lid (e.g. a/2), checked to exist,
# or, prefixed with '!', an inserted onderdeel, checked not to exist yet.
set -eu
grep -v '^#' docs/cycles/lint.tsv | while IFS="$(printf '\t')" read -r cycle xml art lid anchor path; do
  [ -n "$cycle" ] || continue
  echo "[$cycle]"
  python3 scripts/lint_amendment.py "$xml" "$art" "$lid" "$anchor" "${path:-}" || exit 1
done

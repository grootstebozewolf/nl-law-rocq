# Build with: make   (requires Rocq 9.x: `rocq makefile`; falls back to coq_makefile)
ROCQMAKEFILE := $(shell command -v rocq >/dev/null 2>&1 && echo "rocq makefile" || echo coq_makefile)

all: Makefile.rocq
	$(MAKE) -f Makefile.rocq

Makefile.rocq: _CoqProject
	$(ROCQMAKEFILE) -f _CoqProject -o Makefile.rocq

check-admits:
	@! grep -nE '\b(Admitted|admit|give_up|Axioms?|Parameters?|Conjectures?|Hypothes[ie]s)\b' theories/*.v && echo "no Admitted/admit/give_up/Axiom(s)/Parameter(s)/Conjecture(s)/Hypothesis"

audit: all
	sh scripts/audit.sh

statements: all
	sh scripts/statements.sh

# usage: make statements-diff BASE=<ref>
statements-diff: all
	sh scripts/statements-diff.sh $(BASE)

# lint proposed amendments against the official XML (needs python3)
lint:
	sh scripts/lint-cycles.sh

# second reading: statute quotes of a write-up verbatim in the official XML
# usage: make quotes DOC=docs/cycles/<write-up>.md [XML=sources/<file>.xml]
XML ?= sources/BWBR0011353_2026-01-01_1.xml
quotes:
	python3 scripts/check_quotes.py $(XML) $(DOC)

clean:
	@if [ -f Makefile.rocq ]; then $(MAKE) -f Makefile.rocq clean; fi
	rm -f Makefile.rocq Makefile.rocq.conf .Makefile.rocq.d

.PHONY: all clean check-admits audit statements statements-diff lint quotes

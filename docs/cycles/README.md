# Red-green-refactor cycles

Dutch law (the Burgerlijk Wetboek, the Wet IB 2001) treated as a buggy codebase. Each cycle finds one real
defect in the statute as written, pins it with a Rocq counterexample (Red),
proposes the smallest amendment that resolves it (Green), and improves the
code without changing any existing statement (Refactor). One PR per cycle,
three commits. Nothing here is a claim about how courts decide today.

| Date | Articles | Kind of defect | Write-up | PR |
|---|---|---|---|---|
| 2026-12-07 | BW 3:105 lid 2, 3:125 lid 2 | circular: two self-consistent outcomes | [2026-12-07-verjaring-3-105-lid2-cirkel.md](2026-12-07-verjaring-3-105-lid2-cirkel.md) | #2 (merged) |
| 2026-12-07 (2) | BW 5:16 lid 2 vs 3:86 lid 1 and 3 | policy incoherence: a thief's labour switches off the good-faith test and theft protection | [2026-12-07-specificatie-5-16-kwade-trouw.md](2026-12-07-specificatie-5-16-kwade-trouw.md) | #4 |
| 2026-12-08 | Wet IB 2001 art. 2.10 lid 1, 2.10a lid 1, 2.12 | conflicting figures: column III rounded down, so one euro more income gives less tax | [2026-12-08-tarief-kolom-iii-daling.md](2026-12-08-tarief-kolom-iii-daling.md) | this cycle's PR (stacked on #4) |

Rules every cycle follows:

* The defect must be defensible from the official text (BWB XML in
  `sources/`), not from a modelling shortcut. If a day's reading finds
  nothing that qualifies, the cycle says so instead of inventing one.
* The QEX encodes the current text faithfully; abstractions are listed.
* Green adds no Axiom, Parameter, Admitted, admit or give_up, proves the QEX
  is resolved, and proves agreement with the current text on non-defective
  cases. Names do not promise more than is proved; presumptions stay
  conditional.
* Refactor keeps every existing statement: `make statements-diff BASE=<green
  commit>` must report every statement unchanged.
* The audit fails if a write-up here is not linked from this index.

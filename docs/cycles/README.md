# Red-green-refactor cycles

Dutch law (the Burgerlijk Wetboek, the Wet IB 2001) treated as a buggy codebase. Each cycle finds one real
defect in the statute as written, pins it with a Rocq counterexample (Red),
proposes the smallest amendment that resolves it (Green), and improves the
code without changing any existing statement (Refactor). One PR per cycle,
three commits. Nothing here is a claim about how courts decide today.

| Date | Articles | Defect class | Defect | Provenance | Write-up | PR |
|---|---|---|---|---|---|---|
| 2026-12-07 | BW 3:105 lid 2, 3:125 lid 2 | circular definition | two self-consistent outcomes: each article's condition is the other's result | proved in Rocq (QEX, fix); statute quotes reading; no second reading recorded; literature and case law not checked | [2026-12-07-verjaring-3-105-lid2-cirkel.md](2026-12-07-verjaring-3-105-lid2-cirkel.md) | #2 (merged) |
| 2026-12-07 (2) | BW 5:16 lid 2 vs 3:86 lid 1 and 3 | policy incoherence | a thief's labour switches off the good-faith test and theft protection | proved in Rocq (QEX, fix); incoherence with 3:86/3:99/3:121 reading; parliamentary history not read | [2026-12-07-specificatie-5-16-kwade-trouw.md](2026-12-07-specificatie-5-16-kwade-trouw.md) | #4 |
| 2026-12-08 | Wet IB 2001 art. 2.10 lid 1, 2.10a lid 1, 2.12 (and Wet LB 1964 art. 20a, 20b) | conflicting figures | column III rounded down, so one euro more income gives less tax | proved in Rocq (drops, fix); second reading (quotes, citations, lint); reading (column III history 2001-2026, attribution to Stcrt. 2025, 40487) | [2026-12-08-tarief-kolom-iii-daling.md](2026-12-08-tarief-kolom-iii-daling.md) | #5 (stacked on #4) |
| 2026-12-09 | Wet IB 2001 art. 8.11 lid 2 onderdelen a and b with art. 10.7 lid 2 and lid 8 (and Wet LB 1964 art. 22a via 22d) | conflicting figures | the percentage of onderdeel a is rounded down (8,324% against 996 / 11.965 = 8,32428%), so its € 996 maximum is only reached at € 11.965,41 and for 40 cent above the threshold of onderdeel b the credit outgrows the levy: more income, less tax (also in 2017, 2020, 2022, 2025) | proved in Rocq (gap, size, years, fix); second reading (statute quotes, citations, lint, against the 2026-02-21 consolidation); reading (printed per-year figures, history attribution to Stb. 2002, 615 / Stb. 2003, 526 / Stcrt. 2025, 40487); parliamentary history and case law not checked | [2026-12-09-arbeidskorting-afronding.md](2026-12-09-arbeidskorting-afronding.md) | #6 (stacked on #5) |
| 2026-12-10 | Wet IB 2001 art. 8.14a lid 1 onderdeel c with lid 3 | vacuous condition | onderdeel c requires a strictly lower arbeidsinkomen than the partner, lid 3 gives the credit "alleen voor de oudste" when the incomes are equal, but then neither partner passes onderdeel c: lid 3 can never trigger and a couple with equal arbeidsinkomen gets no combinatiekorting (€ 3.032 at € 40.000), one cent difference gives it in full | proved in Rocq (vacuity, QEX, fix); second reading (statute quotes, citations, lint, Stb. 2003, 526 text, against the 2026-02-21 consolidation); reading (persistence over 661 BWB versions 2004-2026, 2011 wording change unattributed); parliamentary history, case law and Belastingdienst practice not checked | [2026-12-10-iack-gelijk-inkomen.md](2026-12-10-iack-gelijk-inkomen.md) | #7 (stacked on #6) |
| 2026-12-11 | Wet IB 2001 art. 8.16a lid 1 with art. 8.17 lid 1 and 2 (and, as contrast, Wet LB 1964 art. 22aa, 22b) | conflicting rules | the jonggehandicaptenkorting is excluded "tenzij voor hem de ouderenkorting geldt", and the ouderenkorting "geldt" by age alone (8.17 lid 1) while its amount falls to nihil (lid 2): at the AOW age with a Wajong right the € 923 is lost for a smaller ouderenkorting from € 53.628,67 and for nothing from € 59.782 (QEX: € 60.000: € 0 against € 923 the year before); arose when Stb. 2011, 288 moved the income test of art. 8.17 from lid 1 to lid 2 (in werking 2013-01-01) and left 8.16a untouched | proved in Rocq (QEX, thresholds, fix); second reading (statute quotes, citations, lint, Stb. 2011, 288 and 2012, 669 attribution, against the 2026-02-21 consolidation); reading (that "geldt" in 8.16a is the age test, the Wet LB contrast, original introduction of the "tenzij"); parliamentary history, case law and the Wajong text not checked | [2026-12-11-jongg-ouderenkorting.md](2026-12-11-jongg-ouderenkorting.md) | #8 (stacked on #7) |
| 2026-12-12 | Wet IB 2001 art. 1.2 lid 5 with lid 1 | reference | lid 5 keeps unmarried partners partners after admission to a care home, but only after "de in dat onderdeel bedoelde inschrijving" ends; the inschrijving at the same address is in the aanhef of lid 1, no onderdeel mentions the partners' inschrijving (onderdeel e: a child's), so as written the extension has no referent and never applies (QEX: unmarried couple, one in a verpleeghuis for medical reasons, all conditions of lid 5 met: partnership ends); lid 5 added by Stb. 2010, 873 (in werking 2011-01-01) onto the lid 1 of Stb. 2009, 611; the wide reading (any inschrijving) makes the QEX fail in 2026 and is stated | proved in Rocq (referents, vacuity, QEX, fix, relative to a table of what lid 1 mentions); second reading (statute quotes, citations, lint, Stb. 2010, 873 and 2009, 611 text, against the 2026-02-21 consolidation); reading (that practice reads "lid", the drafting history); parliamentary history, case law and Belastingdienst practice not checked | [2026-12-12-partner-verpleeghuis-onderdeel.md](2026-12-12-partner-verpleeghuis-onderdeel.md) | #9 (stacked on #8) |
| 2026-12-13 | Wet IB 2001 art. 1.2 lid 3 with lid 1 (and, by copy, art. 3 lid 4 Awir) | conflicting rules | lid 3 allows "slechts één partner" and picks among several candidates the 5a AWR partner, else "degene die op grond van de in het eerste lid eerstgenoemde categorie" (onderdeel a); with nobody in a it names no one (QEX: one by c, one by d: loosely read three admissible outcomes, strictly read none) and with two in a it names two (QEX: two with a child by the taxpayer: no admissible outcome); wording from Stb. 2009, 611 art. III A (Fiscale vereenvoudigingswet 2010, in werking 2011-01-01) | proved in Rocq (QEX in two readings, fix); second reading (statute quotes, citations, lint, Stb. 2009, 611 attribution, against the 2026-02-21 consolidation); reading (that practice fills the gap, the Awir parallel, the asymmetry between the persons' partners); parliamentary history, case law and Belastingdienst practice not checked | [2026-12-13-partner-een-partner-rangorde.md](2026-12-13-partner-een-partner-rangorde.md) | #10 (stacked on #9) |

Defect classes: conflicting figures, conflicting rules, circular definition,
vacuous condition, reference, text, temporal, policy incoherence.
Provenance labels: **proved in Rocq** (a checked theorem), **reading** (from
the official text, one pass), **second reading** (checked again by a
separate re-read against the official text).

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
* A proposed amendment is linted against the official XML: every cited
  article/lid exists and every anchor is verbatim. Targets go in
  [`lint.tsv`](lint.tsv); run `make lint` (python3).
* The audit fails if a write-up here is not linked from this index.

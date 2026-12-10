# Cycle 5 (2026-12-10): partners with equal arbeidsinkomen get no combinatiekorting; lid 3 of art. 8.14a is vacuous (art. 8.14a lid 1 onderdeel c and lid 3 Wet IB 2001)

Stacked on PR #6 (cycle 4, branch `cycle/2026-12-09-arbeidskorting-afronding`),
itself stacked on #5 and #4. At the start of this cycle PRs #4, #5 and #6 were
open and unmerged (checked on the GitHub API), so this PR is stacked on the
newest, #6; base commit `fac82c8`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository (column III, cycle 3; the arbeidskorting window, cycle 4) are
both taken, and the third known curiosity (`Kortingen.ahk_zero`, a zero point
of the algemene heffingskorting at € 78.423,09 against the € 78.426 of the
Belastingdienst's table) is the rounding of the percentage 6,398%, a
consequence of the same lid 8 of art. 10.7 and not a new defect (art. 8.10
lid 2 says "doch niet verder dan tot nihil", so nothing breaks). (2) Vacuous
provisions: art. 8.14a lid 3, found by reading the neighbour of the
arbeidskorting, art. 8.14a (inkomensafhankelijke combinatiekorting, IACK),
which shares the arbeidsinkomen with art. 8.11. That is this cycle.

Statute text: Wet IB 2001 (BWBR0011353), official XML 2026-01-01_1 in
`sources/`, re-checked against the latest consolidation 2026-02-21_0. All 733
BWB versions were downloaded for the history. Extract:
`sources/IB2001_art8.14a_iack_2004-2026.txt` (new).

## Read: the defect in plain language

Art. 8.14a lid 1 gives the IACK to a parent of a child under 12 who has
arbeidsinkomen. If the parent has a partner, onderdeel c says the parent only
has the credit when he "een **lager** arbeidsinkomen heeft dan zijn partner":
the lower earner gets it, strictly lower. Lid 3 then treats the case that the
two earn the same: "Indien het arbeidsinkomen [...] gelijk is aan dat van zijn
partner, geldt de [IACK] **alleen voor de oudste** belastingplichtige". That
sentence is meant to give the credit to one of the two, the older.

But with equal arbeidsinkomen neither partner has a lower arbeidsinkomen than
the other, so neither passes onderdeel c, and neither has the credit. Lid 3
says the credit applies "alleen" for the oldest; it is a restriction on top of
lid 1 and restricts a set that is empty in exactly the case it speaks about.
Lid 3 is **vacuous**: removing it changes nothing. Worse, the result is a
cliff: Anna with a partner who earns exactly the same gets nothing; with a
partner who earns one cent more she has the full € 3.032 (2026 maximum, lid
2).

Class: **vacuous condition** (lid 3 can never trigger; the equal-income couple
falls in a hole between onderdeel c and lid 3).

Reading caveat. A purposive reading is possible: lid 3 as an exception to
onderdeel c ("if equal, the older one nevertheless has it"). Then there is no
cliff, and the amended rule below is what that reading says in words. The
text does not say it: "geldt ... alleen voor" restricts, it does not extend.
Whether the Belastingdienst and the courts apply the purposive reading, and
how, was **not checked** (see the end).

## Statute

> **Art. 8.14a lid 1, Wet IB 2001** (version 2026-01-01_1 and 2026-02-21_0).
> De inkomensafhankelijke combinatiekorting geldt voor de belastingplichtige
> indien: a. hij een arbeidsinkomen heeft dat meer bedraagt dan € 6.239; b. in
> het kalenderjaar gedurende ten minste zes maanden een kind dat bij de
> aanvang van het kalenderjaar de leeftijd van 12 jaar niet heeft bereikt tot
> hetzelfde huishouden als de belastingplichtige behoort; en c. hij in het
> kalenderjaar geen partner heeft, dan wel indien hij wel een partner heeft,
> hij in het kalenderjaar een lager arbeidsinkomen heeft dan zijn partner.
> [...]

> **Lid 2.** De inkomensafhankelijke combinatiekorting bedraagt 11,45% van het
> arbeidsinkomen, voor zover dat bij de belastingplichtige meer beloopt dan
> € 6.239, doch niet meer dan € 3.032.
>
> **Lid 3.** Indien het arbeidsinkomen van de belastingplichtige in het
> kalenderjaar gelijk is aan dat van zijn partner, geldt de
> inkomensafhankelijke combinatiekorting alleen voor de oudste
> belastingplichtige.

## QEX

`theories/CombinatiekortingGelijk.v` (new; nothing existing is changed).
Faithful encoding: onderdeel a (arbeidsinkomen over € 6.239), onderdeel c
(strict), lid 3 as an extra **conjunct** (because the text says "alleen
voor"), "de oudste" as a smaller-or-equal birth day number. The open-textured
rest of the article (onderdeel b, the household and the child, sentences 2
and 3 of lid 1, lid 4, lid 5 gelijkstelling of partners) is one input
`kind`. Lid 2 is `iack_bedrag`.

* `lid3_is_vacuous` (proved in Rocq): `geldt_huidig kind b <-> onderdeel a /\
  kind /\ onderdeel c`, for every belastingplichtige: lid 3 has no effect.
* `gelijk_inkomen_geen_korting` (proved in Rocq): with a partner of equal
  arbeidsinkomen nobody has the credit, the oldest included.
* `qex_anna_geen_korting`, `qex_bram_geen_korting` (proved in Rocq): Anna
  (born earlier) and Bram, both € 40.000, child at home: neither has it.
* `qex_bedrag_zou_maximum_zijn` (proved in Rocq): lid 2 at € 40.000 is the
  maximum € 3.032.
* `qex_een_cent_verschil`, `qex_klif` (proved in Rocq): with a partner who
  earns one cent more Anna has the credit; with exactly the same she has none.

Abstractions: arbeidsinkomen in cents is an input (art. 3.1 not modelled);
the 2026 figures; partner as arbeidsinkomen plus birth day; lid 5
(gelijkstelling) is outside the model.

## Amending act behind the wording

* **Art. 8.14a was inserted by the Wet van 18 december 2003, Stb. 2003, 526
  (Belastingplan 2004), artikel I, onderdeel Y**, in force 1 January 2004
  ("Na artikel 8.14 wordt een artikel ingevoegd", as "aanvullende
  combinatiekorting"; BWB metadata `bron="Stb.2003-526" effect="nieuw"`,
  `inwerking="2004-01-01"`). The text of that onderdeel Y has both pieces:
  onderdeel b "met tegenwoordige arbeid **minder** aan winst [...] dan zijn
  partner met tegenwoordige arbeid uit die bronnen heeft genoten" (strict)
  and lid 3 "gelijk is aan dat van zijn partner, geldt de aanvullende
  combinatiekorting alleen voor de oudste belastingplichtige". The defect is
  therefore in the article from the day it was written (reading of the Stb.
  text; the BWB attribution is a metadata field).
* **Persistence** (scan of the BWB versions, `sources/`): in all 661 BWB
  versions that contain art. 8.14a (2004-01-01 to 2026-02-21), the
  comparison with the partner is strict and lid 3 is present. The article
  was reworded without touching that: the rewrite to "inkomensafhankelijke
  combinatiekorting" (version 2009-01-01, BWB source Stb. 2008, 565) and the
  wording "een lager arbeidsinkomen heeft dan zijn partner" (first in the
  version of 2011-01-01, for which the BWB lists Stcrt. 2010, 20600, a
  ministerial regulation, as the source: which act changed the wording was
  not determined) keep the strictness; the 2026 figures come from Stcrt.
  2025, 40487.

## Proposed amendment (suggested wetswijziging)

> **Artikel [..]** In artikel 8.14a, eerste lid, onderdeel c, van de Wet
> inkomstenbelasting 2001 wordt «een lager arbeidsinkomen heeft dan zijn
> partner» vervangen door: een arbeidsinkomen heeft dat niet hoger is dan dat
> van zijn partner.

Effect: with equal arbeidsinkomen both partners pass onderdeel c, and lid 3
does the work it was written for: only the oldest has the credit. Lid 3 and
lid 2 stay. Not resolved, and not claimed: two partners of the **same** age
(equal birth day) with equal arbeidsinkomen are both "de oudste"; both would
have the credit (`gelijk_even_oud_beiden`). Closing that is a policy choice
(let them choose, split it, or another tie-break), not made here.

`theories/CombinatiekortingGelijkWijziging.v` (new):

* `nieuw_anna` / `nieuw_bram_niet` (proved in Rocq): the QEX couple: exactly
  Anna has the credit; `nieuw_anna_bedrag`: lid 2 is unchanged (€ 3.032).
* `gelijk_ongelijke_leeftijd_precies_een` (proved in Rocq): partners with
  equal arbeidsinkomen (over the threshold, `kind` for both) and different
  birth days: exactly one has the credit.
* `behoud_zonder_gelijk_inkomen` (proved in Rocq): without a partner, or with
  a partner of different arbeidsinkomen, amended = current.
* `nieuw_verruimt`, `nieuw_alleen_gelijk_inkomen_erbij` (proved in Rocq): the
  amendment only adds, and only for equal arbeidsinkomen with a partner, to
  the oldest.
* `hoger_inkomen_geen_korting` (proved in Rocq): the higher earner of a couple
  still does not have the credit.
* `gelijk_even_oud_beiden` (proved in Rocq): the remaining gap, as a theorem
  so the name does not promise more.

No Axiom, Parameter, Admitted, admit or give_up. Open-textured: `kind`, the
arbeidsinkomen and the birth days are inputs.

### Lint against the BWB XML

`make lint`, targets in `docs/cycles/lint.tsv` (cycle 2026-12-10), run on
BWBR0011353 2026-01-01_1 (and, by hand, on 2026-02-21_0):

| Target | Exists | Anchor | Result |
|---|---|---|---|
| IB art. 8.14a lid 1 (onderdeel c) | yes | "hij in het kalenderjaar een lager arbeidsinkomen heeft dan zijn partner" (the words replaced, with "een lager arbeidsinkomen heeft dan zijn partner" once in the article) verbatim, once | pass |
| IB art. 8.14a lid 1 | yes | "c. hij in het kalenderjaar geen partner heeft, dan wel indien hij wel een partner heeft" verbatim, once (onderdeel c is the third onderdeel, a, b, c exist) | pass |
| IB art. 8.14a lid 3 | yes (lid 1 to 5) | the full sentence of lid 3 verbatim, once | pass |

Cross-references: the inserted words contain none. Nothing is inserted as a
new article, lid or onderdeel, so no number can clash. No provision of the
Wet IB 2001 cites art. 8.14a, eerste lid, onderdeel c, or lid 3 (the
citations of art. 8.14a are in art. 8.2, 10.1 and 10a.30; art. 10a.30 cites
"artikel 8.14a, eerste lid, onderdeel b", not c). The words "niet hoger is
dan" are used elsewhere in the statute (style precedent, not a cross
reference). Lint result: **pass**.

## Second reading

A separate pass, after Green, compared the quotes of this write-up and of the
`.v` files, whitespace-normalised, with the official text of the latest
consolidation (BWBR0011353 2026-02-21_0, freshly downloaded, not the
copy in `sources/`): verbatim art. 8.14a lid 1 (onderdelen a, b, c), lid 2,
lid 3; lid 4 and lid 5 exist as described. The Stb. 2003, 526 quote of
onderdeel Y was compared with the zoek.officielebekendmakingen.nl XML. The
lint anchors were re-run on 2026-02-21_0: same result.

Labels: the vacuity, the QEX and the amended rule are **proved in Rocq**; the
statute quotes, the lint, the citations of lid 1 to 5 and the Stb. 2003, 526
attribution are **second reading**; the persistence scan over the BWB versions,
the 2011 wording change and the remark that the defect is in the article from
the start are **reading**.

## Refactor

Statements unchanged: `make statements-diff BASE=<Green commit>` reports every
statement of the Green commit unchanged (and of the base `fac82c8`).

* `CombinatiekortingGelijk.v`: the entitlement is now one definition with the
  comparison of onderdeel c as a parameter (`onderdeel_c_met`, `geldt_met`);
  `onderdeel_c` and `geldt_huidig` are the instances at `Z.lt` (as printed).
* `CombinatiekortingGelijkWijziging.v`: `onderdeel_c_nieuw` and `geldt_nieuw`
  are the instances at `Z.le`; the new general lemma `geldt_met_mono` (a wider
  comparison only widens the entitlement) proves `nieuw_verruimt` in one line
  instead of a repeated case analysis, and covers any further amendment of
  the comparison.
* `docs/cycles/README.md` and the root `README.md` list the cycle; the PR
  column of cycles 3 and 4 names their PRs.

## Not checked

Parliamentary history (the memorie van toelichting to Stb. 2003, 526, the
Kamerstukken of the Belastingplan 2004 (BWB metadata: 29210) and the reasons for strict "minder"/"lager") and case law
were not read; whether the Belastingdienst applies lid 3 as an exception to
onderdeel c in practice, and its published handleiding, were not checked; the
2011 attribution of the wording change was not resolved; art. 8.14a lid 5
(gelijkstelling), the corresponding rules for the aanvullende
combinatiekorting before 2009 (different figures) and the interaction with
art. 8.14b ff. are outside the model.

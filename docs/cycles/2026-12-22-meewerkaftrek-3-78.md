# Cycle 17 (2026-12-22): art. 3.78 lid 1 Wet IB 2001 lets the meewerkaftrek gelden where lid 2 states no amount

Stacked on PR #19 (cycle 16, branch `cycle/2026-12-21-ahk-drempel-8-10`),
itself stacked on #18 and #17. At the start of this cycle PRs #17, #18 and #19
were open and unmerged (checked with `gh pr list`; #1 to #15 are merged, #16
is an issue), so this PR is stacked on the newest, #19; base commit `f741195`.
Yesterday's PR (#19) is **not merged**.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository are taken (column III, cycle 3; the arbeidskorting window,
cycle 4) or are not defects of the statute (the marginal rate above the top
rate is the phase-out as written; the AOW-age AHK of € 1.555,32 against a
Belastingdienst table of € 1.556 is a difference with that table). The KIA
table of art. 3.41 lid 2 ending at € 0,96 was logged in cycle 11 and not
taken. (2) Vacuous provisions: art. 8.22 still prints a toeslag, but the
consolidation marks it as not in force (already logged). A scan of in-force
articles that cite a repealed article of the same Act found only the dated
"zoals dat luidde" references of hoofdstuk 10bis and 10a, and art. 8.22.
(3) Next to the ondernemersaftrek already read (art. 3.78a, cycle 13) and
the indexation of cycles 14 to 16: art. 3.78, the meewerkaftrek, the
remaining part of art. 3.74 that no cycle had encoded. Lid 1 says the
deduction geldt whenever the partner performs unpaid labour. Lid 2's table
starts at 525 hours and has no row below that. That gave the defect.
Other candidates looked at and not taken: art. 10.7 lid 4, lid 6 and lid 7
set the arbeidskorting thresholds at 43,46%, 93,87% and a further formula
of the minimum wage, and state no rounding (the printed € 11.965,
€ 25.845 and € 45.592 sit within € 1 of those figures; cycle 16 recorded
the same kind of gap for art. 10.6b and did not take it); art. 6.19's
income test at the first row of art. 2.10a is a hard cutoff as written.

## Read: the defect in plain language

The meewerkaftrek (art. 3.78) is one of the five parts of the
ondernemersaftrek (art. 3.74 onderdeel c). The MKB-winstvrijstelling
(art. 3.79a) is 12,7% of the profit after that joint amount. Lid 1 says the
deduction **geldt** for an entrepreneur who:

* meets the urencriterium (art. 3.6: 1225 hours);
* has a partner who performs labour without any remuneration in an
  enterprise from which the taxpayer enjoys profit as entrepreneur.

Lid 1 says nothing about how many hours that labour takes. Lid 2 then
states the amount by a table of the partner's hours:

* from 525 and below 875: 1,25% of the winst;
* from 875 and below 1 225: 2%;
* from 1225 and below 1 750: 3%;
* from 1 750: 4%.

There is no row for fewer than 525 hours. The KIA table of art. 3.41 lid 2,
in the same chapter, opens with an explicit row for the band below its
first positive amount ("niet meer dan € 2.900: € 0"). Art. 3.78 lid 2
does not.

Noor is a realistic case. She is an entrepreneur in 2026 and works 1300
hours, so the urencriterium holds. Her partner works 400 hours without any
remuneration in the enterprise (about eight hours a week). The winst of
lid 3 is € 40.000. Lid 1 says the deduction geldt. No row of lid 2
matches. The statute states **no amount**. The ondernemersaftrek, which is
the joint amount of the five parts, and the MKB-winstvrijstelling, which
is a percentage of the profit after that joint amount, then have no amount
either.

At 525 hours the first row does match: 1,25% of € 40.000 is € 500. The
gap is every positive number of hours below 525, not the boundary itself.
The general fact is the one that is proved: every entrepreneur for whom
lid 1 holds, with a positive number of partner hours below 525, gets no
amount.

Defect class: **conflicting rules** (lid 1 says the deduction applies; lid 2
does not state what it is).

## The statute

Official consolidated text, BWBR0011353, version 2026-01-01_1 (in
`sources/`) and 2026-02-21_0 (the latest consolidation on the BWB manifest
of 2026-12-22; same text for these articles). Extracts, the 2002 text and
Stb. 2000, 215:
[`sources/IB2001_art3.78_meewerkaftrek_2001-2026.txt`](../../sources/IB2001_art3.78_meewerkaftrek_2001-2026.txt).

> **Art. 3.78 lid 1.** 1. De meewerkaftrek geldt voor de ondernemer die aan
> het urencriterium voldoet en van wie de partner zonder enige vergoeding
> arbeid verricht in een onderneming waaruit de belastingplichtige als
> ondernemer winst geniet.

> **Art. 3.78 lid 2.** 2. Bij arbeid van de partner die gedurende het
> kalenderjaar een aantal uren in beslag neemt gelijk aan of meer dan maar
> minder dan bedraagt de meewerkaftrek 525 875 1,25% van de winst 875
> 1 225 2% van de winst 1225 1 750 3% van de winst 1 750 – 4% van de
> winst

> **Art. 3.78 lid 3.** 3. Voor de toepassing van dit artikel wordt onder
> winst verstaan het gezamenlijke bedrag van de winst die de
> belastingplichtige als ondernemer geniet uit ondernemingen waarin de
> partner zonder enige vergoeding arbeid verricht, verminderd met: [...]

> **Art. 3.6 lid 1.** 1. In deze afdeling en de daarop berustende
> bepalingen wordt verstaan onder urencriterium: het gedurende het
> kalenderjaar besteden van ten minste 1225 uren aan werkzaamheden voor
> een of meer ondernemingen waaruit de belastingplichtige als ondernemer
> winst geniet, indien: [...]

> **Art. 3.74.** De ondernemersaftrek is het gezamenlijke bedrag van: a. de
> zelfstandigenaftrek; b. de aftrek voor speur- en ontwikkelingswerk; c. de
> meewerkaftrek; d. de startersaftrek bij arbeidsongeschiktheid, en e. de
> stakingsaftrek.

> **Art. 3.79a.** De MKB-winstvrijstelling bedraagt 12,7% van het
> gezamenlijke bedrag van de winst die de belastingplichtige als ondernemer
> geniet uit een of meer ondernemingen (paragraaf 3.2.2) nadat dit bedrag is
> verminderd met de ondernemersaftrek (paragraaf 3.2.4).

The XML of lid 2 writes "1 225" and "1 750" with a space in some cells and
"1225" without a space in another. Stb. 2000, 215 writes "1750" without a
space in the last hours cell; the consolidations opened write "1 750". The
four bands are the same.

## Red: the counterexample (`theories/Meewerkaftrek.v`)

Encoding. Lid 1 is `mw_lid1`: urencriterium (1225 hours), a partner, unpaid
labour, and a positive number of those hours ("arbeid verricht"). Lid 2 is
`mw_bedrag`, an `option Z`: `Some` of the percentage of the winst for each
of the four rows, `None` below 525. The deduction `mw_aftrek` is that
amount where lid 1 holds, and zero where lid 1 fails. `None` is not zero:
the statute has not stated an amount. Art. 3.74 (`mw_oa`) adds the other
four parts, an input; a missing meewerkaftrek makes the joint amount
missing. Art. 3.79a (`mw_mkb`) is 12,7% (127/1000, truncating) of the
profit after that joint amount; a missing joint amount makes the
vrijstelling missing.

| Theorem | Statement |
|---|---|
| `mw_lid2_bepaald_vanaf_525` | from 525 hours lid 2 has an amount |
| `mw_lid2_geen_onder_525` | below 525 hours lid 2 is `None` |
| `mw_lid2_banden` | on € 40.000 the four rows give € 500, € 800, € 1.200, € 1.600 |
| `mw_qex_lid1` | **QEX**: lid 1 holds for Noor |
| `mw_qex_lid2` | **QEX**: lid 2 has no amount at 400 hours |
| `mw_qex_aftrek` | **QEX**: the deduction is `None` |
| `mw_qex_oa`, `mw_qex_mkb` | **QEX**: the ondernemersaftrek and the MKB-winstvrijstelling are `None` |
| `mw_grens_525` | at 525 hours lid 1 holds and the deduction is € 500 |
| `mw_gap` | every lid 1 case with 0 < hours < 525 has no amount, and so neither has the joint ondernemersaftrek or the MKB-winstvrijstelling |

Abstractions: the entrepreneur's hours are a number (art. 3.6 lid 2 folded
in); "partner", "zonder enige vergoeding" and the winst of lid 3 are
inputs; 1,25% truncates toward zero (exact on the amounts used); a
negative winst is not rewritten to nihil.

## History: which act introduced the wording

**Stb. 2000, 215** (Wet inkomstenbelasting 2001, signed 11 May 2000,
published 30 May 2000, in werking 1 January 2001 by Stb. 2000, 216) enacted
art. 3.78. Lid 1 of that text is the current lid 1, without a 525-hour
test. Lid 2 of that text is the current table, starting at 525, with no
row below.

The WTI of BWBR0011353 records one version of art. 3.78: nieuwe-regeling,
2001-01-01, versie-id 4358842. The consolidations opened (2002-04-01_0, the
first on the manifest; 2010-01-01_0; 2020-01-01_0; 2026-01-01_1;
2026-02-21_0) have the same three leden, bron Stb. 2000, 215. No later
act amends the article. The defect is in the original text.

## Green: the proposed amendment (`theories/MeewerkaftrekWijziging.v`)

Suggested wetswijziging:

> In artikel 3.78, eerste lid, van de Wet inkomstenbelasting 2001 wordt «van wie de partner zonder enige vergoeding arbeid verricht» vervangen door «van wie de partner in het kalenderjaar ten minste 525 uren zonder enige vergoeding arbeid verricht».

Lid 2 is not touched. "Ten minste 525 uren" is exactly the first row of
the table. After the amendment, lid 1 holds only where lid 2 has an
amount. Below 525 hours the deduction is zero, a definite amount, so the
ondernemersaftrek and the MKB-winstvrijstelling are defined.

What is proved (relative to the model of the Red file):

| Theorem | Statement |
|---|---|
| `mw_nieuw_qex_lid1`, `mw_nieuw_qex_nul` | **QEX resolved**: lid 1 no longer holds, the deduction is € 0 |
| `mw_nieuw_qex_oa`, `mw_nieuw_qex_mkb` | the ondernemersaftrek is € 0 and the MKB-winstvrijstelling on € 40.000 is € 5.080 |
| `mw_nieuw_lid2_bepaald` | whenever the amended lid 1 holds, lid 2 has an amount |
| `mw_nieuw_totaal`, `mw_nieuw_oa_totaal`, `mw_nieuw_mkb_totaal` | the amended deduction, the ondernemersaftrek and the MKB-winstvrijstelling always have an amount |
| `mw_nieuw_gelijk_vanaf_525` | from 525 hours the amended deduction is the current one |
| `mw_nieuw_gelijk_zonder_lid1` | where lid 1 already fails, the amended deduction is the current one |
| `mw_nieuw_verschil_alleen_gat` | they differ only where lid 1 holds and the hours are below 525 |
| `mw_nieuw_grens_525` | at 525 hours the amended rule still gives € 500 |

Nothing is claimed about practice already refusing the deduction below
525 hours.

### Lint (against the BWB XML, `make lint`, lines `2026-12-22` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml` and against a fresh
download of 2026-02-21_0 (same text for arts. 3.6, 3.41, 3.74, 3.78 and
3.79a). Result: **all pass**.

* art. 3.78 lid 1: «van wie de partner zonder enige vergoeding arbeid
  verricht» occurs exactly once;
* art. 3.78 lid 1: «De meewerkaftrek geldt voor de ondernemer die aan het
  urencriterium voldoet» occurs exactly once;
* art. 3.78 lid 2: «1,25% van de winst» occurs exactly once; the table has
  four rows, the first starting at 525;
* art. 3.78 lid 2: «Bij arbeid van de partner die gedurende het
  kalenderjaar een aantal uren in beslag neemt» occurs exactly once;
* art. 3.78 lid 3: «ondernemingen waarin de partner zonder enige
  vergoeding arbeid verricht» occurs exactly once;
* art. 3.6 lid 1: «ten minste 1225 uren» occurs exactly once;
* art. 3.74: «de meewerkaftrek» occurs exactly once;
* art. 3.79a: «nadat dit bedrag is verminderd met de ondernemersaftrek»
  occurs exactly once;
* art. 3.41 lid 2: «28% van het investeringsbedrag» occurs exactly once;
  the table's first row is the explicit € 0 band.

No article, lid or onderdeel is inserted, so no free-number check is
needed. The replacement words are new; the anchor they replace is
verbatim.

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=1485fe6`: every statement unchanged, 861 statements of that commit,
868 now):

* **The 525-hour test as a parameter of lid 1.** `mw_lid1_met` takes the
  hours test. The current `mw_lid1` is the instance that accepts every
  number of hours (`mw_drempel_geen`; `mw_lid1_met_geen`). The amended
  `mw_lid1_nieuw` is the instance `mw_drempel_525` (`mw_lid1_nieuw_met`).
  `mw_aftrek` and `mw_aftrek_nieuw` are the matching instances of
  `mw_aftrek_met` (`mw_aftrek_is_met`, `mw_aftrek_nieuw_met`).
* **Lid 2 has an amount exactly from 525 hours.** `mw_bedrag_some_iff`.
  The Green totality and agreement proofs go through `mw_aftrek_met_totaal`
  and `mw_aftrek_met_gelijk`.

* **Checks.** Build, `make check-admits`, `make audit` (527 headline, 868
  overall, all closed; unique names pass), `make lint` and `make quotes`
  on this write-up (6 of 6) pass.

## Second reading

A separate re-read on 2026-12-22 against freshly downloaded official texts
(BWBR0011353 versions 2002-04-01_0, 2010-01-01_0, 2020-01-01_0, 2026-01-01_1
and 2026-02-21_0; Stb. 2000, 215; the WTI of BWBR0011353), and against
`sources/BWBR0011353_2026-01-01_1.xml`:

* the statute quotes of this write-up: verbatim (`make quotes`);
* the lint of the amendment against 2026-01-01_1: all pass; 2026-02-21_0
  has the same text for arts. 3.6, 3.41, 3.74, 3.78 and 3.79a;
* Stb. 2000, 215 art. 3.78: lid 1 has no 525-hour test, lid 2's table
  starts at 525;
* the WTI: one version of art. 3.78, nieuwe-regeling, 2001-01-01.

Not re-checked by a second reading: the BWB versions between the dates
above (not downloaded), and any consolidatie after 2026-02-21_0 (the
manifest of 2026-12-22 has none).

## Provenance of the findings

* **proved in Rocq**: lid 2 has an amount from 525 hours and none below;
  the four bands on € 40.000; Noor's lid 1 holds and lid 2, the
  deduction, the ondernemersaftrek and the MKB-winstvrijstelling have no
  amount; at 525 hours the deduction is € 500; the gap for every lid 1
  case with 0 < hours < 525; the fix (lid 1 requires 525 hours, the QEX
  is € 0, the amounts are total, agreement from 525 hours and where lid 1
  already fails), relative to the model above.
* **second reading**: statute quotes, the lint, Stb. 2000, 215 art. 3.78,
  the WTI entry, and the identical text in the consolidations opened.
* **reading**: that "arbeid verricht" is a positive number of hours; that
  the missing row, rather than an implied nihil, is what leaves the
  amount unstated; the contrast with the first row of art. 3.41 lid 2.

## Not checked

The memorie van toelichting of the Wet IB 2001 (Kamerstukken 26 727) was
not read. No case law, Belastingdienst practice or literature was
searched. No claim is made about how a court would fill the missing row,
or about whether 400 unpaid hours are claimed in practice.

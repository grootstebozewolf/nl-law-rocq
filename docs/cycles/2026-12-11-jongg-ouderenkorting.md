# Cycle 6 (2026-12-11): at the AOW age the ouderenkorting switches off the jonggehandicaptenkorting even when it is smaller, or nihil (art. 8.16a lid 1 with art. 8.17 lid 1 and 2 Wet IB 2001)

Stacked on PR #7 (cycle 5, branch `cycle/2026-12-10-iack-gelijk-inkomen`),
itself stacked on #6, #5 and #4. At the start of this cycle PRs #4 to #7 were
open and unmerged (checked with `gh pr list`), so this PR is stacked on the
newest, #7; base commit `b6c8886`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository (column III, cycle 3; the arbeidskorting window, cycle 4) were
taken in earlier cycles; the AHK zero point (`Kortingen.ahk_zero`, € 78.423,09
against the € 78.426 of the Belastingdienst's table) is the rounding of the
6,398% of art. 8.10 lid 2 and breaks nothing ("doch niet verder dan tot
nihil"). Nothing else known in the repository was open. (2) Vacuous
provisions: taken in cycle 5 (art. 8.14a lid 3). This cycle read the other
heffingskortingen of afdeling 8.2 next to the covered ones (the repository
models art. 8.10 and 8.11 and, in cycle 5, 8.14a; art. 8.16a to 8.18 are
listed as not modelled in `AOW.v` and the README) and found (3) a conflict between two articles, art. 8.16a lid 1 and art. 8.17.

Statute text: Wet IB 2001 (BWBR0011353), official XML 2026-01-01_1 in
`sources/`, re-checked against the latest consolidation 2026-02-21_0; Wet op de
loonbelasting 1964 (BWBR0002471, 2026-10-08_0) for art. 22aa and 22b. History:
the first BWB version of every year 2002 to 2026 and every version from
2012-01-01 to 2013-01-15 of BWBR0011353, and the Staatsblad texts Stb. 2011,
288 and Stb. 2012, 669. Extract:
`sources/IB2001_art8.16a_8.17_jongg_ouderen_2002-2026.txt` (new).

## Read: the defect in plain language

The jonggehandicaptenkorting (€ 923 in 2026) is for people with a Wajong
benefit (or arbeidsondersteuning). Art. 8.16a lid 1 gives it to them "tenzij
voor hem de ouderenkorting geldt": whoever has the ouderenkorting does not
get it, a sensible either/or. But art. 8.17 lid 1 makes the ouderenkorting
"gelden" by age alone (AOW age reached at the end of the year), and lid 2
then lets its AMOUNT fall with the verzamelinkomen: € 2.067 less 15% of the
verzamelinkomen above € 46.002, "doch niet verder dan tot nihil". Art. 8.16a
asks only whether the ouderenkorting "geldt", not what it comes to. So a
Wajong beneficiary in the year of reaching the AOW age:

* up to a verzamelinkomen of € 53.628,66: the ouderenkorting is at least
  the € 923: the either/or is harmless;
* from € 53.628,67: the ouderenkorting is smaller than the € 923 it
  replaces (€ 717,30 at € 55.000);
* from € 59.782 the ouderenkorting is nihil and the € 923 is gone as well:
  both credits are nihil. QEX: Wanda, verzamelinkomen € 60.000, has € 923 of
  credit in the year before she reaches the AOW age and nothing in the year
  she does.

How it came about (BWB history, `sources/` extract): until 2012 art. 8.17
lid 1 itself said "en die een verzamelinkomen heeft van niet meer dan
€ 35 450", so above the limit the ouderenkorting did not "gelden" and the
Wajong credit stayed. The Wet uniformering loonbegrip (Stb. 2011, 288),
art. XXX onderdeel G, rewrote art. 8.17 with effect from 1 January 2013:
lid 1 lost the income test and lid 2 became "€ 884 [...] indien [...] een
verzamelinkomen van niet meer dan € 34 934. Indien [...] van meer dan
€ 34 934 bedraagt de ouderenkorting € 150" (figures later raised by Stb.
2012, 669, art. XXV onderdeel C; the flat € 150 above the limit lasts to the
version of 2018, the sliding scale to nihil is in the first version of 2019). Art. 8.16a lid 1
kept "tenzij voor hem de ouderenkorting geldt". From 2013 the exception thus
also applied above the old limit, first for a flat € 150, today for an amount
that can be nihil. Whether the legislator intended this is not known to this
cycle (see Not checked).

Same pattern in the loonheffing: Wet LB 1964 art. 22aa lid 1 ("is de
jonggehandicaptenkorting van toepassing") and art. 22b lid 1 ("is de
ouderenkorting van toepassing") contain no "tenzij": in the withholding both
apply, in the assessment of art. 8.16a only the ouderenkorting does. That is
a second, smaller inconsistency (reading), not modelled.

Defect class: **conflicting rules** (8.16a lid 1 "geldt" against the
amount-reduction of 8.17 lid 2), of temporal origin (the income test moved
from lid 1 to lid 2 in Stb. 2011, 288). Provenance: the arithmetic and the
QEX are **proved in Rocq**; that "geldt" in 8.16a is the age test of 8.17
lid 1 is **reading** (see Not checked).

## Statute

Art. 8.16a Wet IB 2001, 2026-01-01_1 and 2026-02-21_0:

> 1 De jonggehandicaptenkorting geldt voor de belastingplichtige die in het
> kalenderjaar op grond van de Wet arbeidsongeschiktheidsvoorziening
> jonggehandicapten recht heeft op toekenning van een uitkering of op
> arbeidsondersteuning, tenzij voor hem de ouderenkorting geldt.
> 2 De jonggehandicaptenkorting bedraagt € 923.

Art. 8.17:

> 1 De ouderenkorting geldt voor de belastingplichtige die bij het einde van
> het kalenderjaar, of indien de belastingplicht in de loop van het jaar is
> geëindigd, bij het einde van de belastingplicht, de pensioengerechtigde
> leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet,
> heeft bereikt.
> 2 De ouderenkorting bedraagt € 2.067, verminderd, doch niet verder dan tot
> nihil, met 15% van het verzamelinkomen voor zover dat meer bedraagt dan
> € 46.002.

## QEX

`theories/JonggehandicaptenOuderenkorting.v` (Red):

* `ouderenkorting_bedrag` is art. 8.17 lid 2; `ouderen_geldt` is lid 1 (the AOW
  age is the input `aow_leeftijd`, art. 7a AOW is not modelled);
  `jongg_geldt_huidig` is art. 8.16a lid 1 (the Wajong right is the input
  `wajong_recht`); `totaal_huidig` is the sum of both credits.
* `qex_wanda_totaal_nihil`, `qex_wanda_vorig_jaar_krijgt_923`,
  `qex_ouder_worden_kost_923` (proved in Rocq): Wanda, € 60.000: nihil;
  one year earlier, same income: € 923.
* `ouderen_ten_minste_jongg_tot` / `ouderen_minder_dan_jongg_vanaf` (proved in
  Rocq): the ouderenkorting is at least € 923 up to € 53.628,66 and below it
  from € 53.628,67; `ouderen_positief_tot` / `ouderen_nihil_vanaf`: positive
  below € 59.782, nihil from there.
* `huidig_minder_dan_jongg_alleen`, `huidig_nihil_vanaf` (proved in Rocq): the
  general statements for anybody at the AOW age with a Wajong right.

Abstractions: the set-off against the tax (art. 8.1 to 8.3), the other
heffingskortingen and the loonheffing are not modelled; whether the Wajong
right can exist in the year of reaching the AOW age is an input (the Wajong
benefit generally ends at the AOW age; the year of reaching it, with the right
for part of the year, is the case; not checked in the Wajong text).

## Amending act behind the wording

* The words "tenzij voor hem de ouderenkorting geldt" are in art. 8.16a lid 1
  in every version examined, from the first BWB version (2002-04-01_0) to
  2026-02-21_0, and were not touched by any of the wijzigingswetten that
  changed the rest of the article (benefit wording, "arbeidsondersteuning",
  the Wajong title, amounts). Their original introduction is therefore the Wet
  IB 2001 itself (in the 2002-04-01_0 version BWB gives Stcrt. 2001, 250 as bron of
  art. 8.16a, the indexation of the amounts, and Stb. 2000, 215 as bron of
  most of the act; the original Staatsblad text was not read): **reading**.
* The change that made the exception bite on the amount: **Stb. 2011, 288**
  (Wet van 6 juni 2011, Wet uniformering loonbegrip), art. XXX onderdeel G
  ("Artikel 8.17 komt te luiden: [...]"), in werking 1 januari 2013 (BWB
  metadata of art. 8.17 in version 2013-01-01_0, together with Stb. 2012, 669,
  Overige fiscale maatregelen 2013, whose art. XXV onderdeel C changed the
  amounts in that new text). Between version 2012-10-29_4 (income test in
  lid 1) and 2013-01-01_0 (no income test in lid 1) the text of art. 8.16a did
  not change. **second reading** (Stb. text and BWB versions re-read against
  each other).
* Art. I onderdeel R of Stb. 2012, 669 replaced "de leeftijd van 65 jaar" in
  art. 8.17 lid 1 by the AOW age: not relevant for the defect.

## Proposed amendment (suggested wetswijziging)

> **Artikel [..]** Artikel 8.16a van de Wet inkomstenbelasting 2001 wordt als
> volgt gewijzigd:
>
> A. In het eerste lid vervalt: , tenzij voor hem de ouderenkorting geldt.
>
> B. Aan het tweede lid wordt een zin toegevoegd, luidende: Indien voor de
> belastingplichtige de ouderenkorting geldt, wordt de
> jonggehandicaptenkorting verminderd met het bedrag van de ouderenkorting,
> doch niet verder dan tot nihil.

Effect: a Wajong beneficiary at the AOW age has the larger of the
ouderenkorting and the € 923, not their sum, not the ouderenkorting alone
where that is smaller, and nothing taken away for nothing. Up to a
verzamelinkomen of € 53.628,66 nothing changes. Art. 8.17 is not touched.
The yearly indexation of the two amounts (art. 10.1 lid 1) keeps working,
since both remain amounts mentioned in the articles. Not resolved, and not
claimed: the loonheffing (art. 22aa and 22b Wet LB 1964, where both credits
apply in the withholding and the assessment corrects it); a policy choice
whether a Wajong beneficiary of AOW age should have both (the either/or is
what the current text means to say).

`theories/JonggehandicaptenOuderenkortingWijziging.v` (Green):

* `nieuw_wanda`, `nieuw_wanda_niet_slechter_dan_vorig_jaar` (proved in Rocq):
  the QEX is resolved.
* `nieuw_is_het_grootste` (proved in Rocq): with AOW age and Wajong right the
  total is the maximum of the two amounts; `nieuw_hoogstens_het_grootste`: for
  every person at most that maximum (never the sum).
* `behoud_zonder_aow_leeftijd`, `behoud_zonder_wajong_recht`,
  `behoud_zolang_ouderenkorting_ten_minste`, `behoud_tot_53628_66` (proved in
  Rocq): unchanged without AOW age, without Wajong right, and up to
  € 53.628,66.
* `nieuw_nooit_minder`, `verschil_alleen_waar_ouderenkorting_lager` (proved in
  Rocq): never less than the current text, different only at AOW age with a
  Wajong right where the ouderenkorting is below € 923.
* `nieuw_antitoon` (proved in Rocq): more verzamelinkomen never gives more
  credit.

No Axiom, Parameter, Admitted, admit or give_up. Open-textured: the AOW age
and the Wajong right are inputs (booleans).

### Lint against the BWB XML

`make lint`, targets in `docs/cycles/lint.tsv` (cycle 2026-12-11), run on
BWBR0011353 2026-01-01_1 and, by hand, on 2026-02-21_0:

| Target | Exists | Anchor | Result |
|---|---|---|---|
| IB art. 8.16a lid 1 | yes | ", tenzij voor hem de ouderenkorting geldt" (the words deleted) verbatim, once | pass |
| IB art. 8.16a lid 2 | yes (lid 1 and 2 only; the sentence is added to lid 2, no new lid) | "De jonggehandicaptenkorting bedraagt € 923." verbatim, once | pass |
| IB art. 8.17 lid 1 | yes | "De ouderenkorting geldt voor de belastingplichtige die bij het einde van het kalenderjaar" verbatim, once | pass |
| IB art. 8.17 lid 2 | yes | "verminderd, doch niet verder dan tot nihil, met 15% van het verzamelinkomen" verbatim, once | pass |

Cross-references: the inserted sentence cites no article number; "de
ouderenkorting" is the heffingskorting of art. 8.17, listed as "j. de
ouderenkorting (artikel 8.17)" in art. 8.2 (art. 8.2 also lists "i. de
jonggehandicaptenkorting (artikel 8.16a)"). "verminderd met [...] doch niet verder dan
tot nihil" repeats the wording of art. 8.17 lid 2 and art. 8.10 lid 2. The
amended article 8.16a is cited in art. 10.1 and in the kortingen list; no
provision cites its lid 1 words. Lint result: **pass**.

## Second reading

After Green, the quotes of this write-up and of the `.v` files were compared,
whitespace-normalised, with the official text of the latest consolidation
(BWBR0011353 2026-02-21_0, freshly downloaded, not the copy in `sources/`):
verbatim art. 8.16a lid 1 and 2 and art. 8.17 lid 1 and 2; the amounts of
the 2013-01-01_0 text and the Stb. 2011, 288 / Stb. 2012, 669 quotes were
compared with the BWB XML and with the zoek.officielebekendmakingen.nl XML of
the Staatsblad. The lint anchors were re-run on 2026-02-21_0: same result.

Labels: the QEX, the thresholds and the amended rule are **proved in Rocq**;
the statute quotes, the lint, the citations of art. 8.16a, 8.17 and the
Stb. 2011, 288 / 2012, 669 attributions are **second reading**; the
interpretation that "geldt" in 8.16a is satisfied by the age test of
8.17 lid 1, the Wet LB contrast and the original introduction of the
"tenzij" are **reading**.

## Refactor

Statements unchanged: `make statements-diff BASE=<Green commit>` reports every
statement of the Green commit unchanged (and of the base `b6c8886`).

* `JonggehandicaptenOuderenkorting.v`: the sum of both credits is one
  definition with the rule for the jonggehandicaptenkorting as a parameter
  (`totaal_met`); `totaal_huidig` is the instance at the printed rule. New
  general lemma `totaal_met_mono` (a rule giving at least as much
  jonggehandicaptenkorting gives at least as much in total).
* `JonggehandicaptenOuderenkortingWijziging.v`: `totaal_nieuw` is the instance
  at the amended rule; `nieuw_nooit_minder` is now one application of
  `totaal_met_mono` plus the pointwise comparison instead of its own case
  analysis; the proofs avoid `simpl` (it unfolds the scaled constants and blew
  the memory use up to several GB on a case split) and use `cbn` on named
  functions.
* `docs/cycles/README.md` and the root `README.md` list the cycle.

## Not checked

Parliamentary history (the memorie van toelichting to Stb. 2011, 288, the
Kamerstukken 32 131 and 33 403) and case law were not read; so it is not
known whether the legislator meant the "tenzij" to survive the move of the
income test, nor whether the Belastingdienst applies art. 8.16a lid 1 in
practice as an age test or as "ouderenkorting is toegekend". The Wajong text
(whether the right to benefit or arbeidsondersteuning runs beyond the AOW age
in some cases) was not read; the year of reaching the AOW age is the safe
case. Not checked: art. 8.1 to 8.3 (how the credits are set off), the other
heffingskortingen at the AOW age, the 2013 to 2025 versions between the
yearly firsts (only the first BWB version of each year was compared, plus all
versions from 2012-01-01 to 2013-01-15), the original Staatsblad text of the
Wet IB 2001 (Stb. 2000, 215), the loonheffing beyond the quotes of
art. 22aa, 22b Wet LB 1964.

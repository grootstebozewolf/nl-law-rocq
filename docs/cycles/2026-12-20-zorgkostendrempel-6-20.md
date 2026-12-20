# Cycle 15 (2026-12-20): art. 6.20 lid 1 Wet IB 2001 drops the zorgkostendrempel when income crosses € 9.680

Stacked on PR #17 (cycle 14, branch `cycle/2026-12-19-inflatiecorrectie-6-17-lid4`),
which was still open and unmerged when this cycle started. Base commit `7833723`.

The defect was given as a verified finding and checked against the official XML
before anything was encoded. One figure of the 2022 table needed a correction
from the sources. The 1 January 2022 consolidation prints € 8.039 in lid 1
onderdelen a and b, while lid 2 already replaces that amount by € 16.186
(twice € 8.093). Stcrt. 2022, 8534 art. I, in werking 1 April 2022 with
terugwerkende kracht to 1 January 2022, replaced € 8.039 by € 8.093. The
cliff is open on both figures. The year table uses the 1 January
consolidation, as in earlier cycles.

## Read: the defect in plain language

Art. 6.20 lid 1 sets the drempel for uitgaven voor specifieke zorgkosten.
The expenses count only for so far as they, after the verhoging of art. 6.19,
exceed:

* onderdeel a: verzamelinkomen ≤ € 9.680 → a flat **€ 166**;
* onderdeel b: € 9.680 < verzamelinkomen ≤ € 51.411 → **1,65%** of
  verzamelinkomen;
* onderdeel c: verzamelinkomen > € 51.411 → **1,65% van € 51.411** plus
  5,75% of the excess over € 51.411.

Art. 6.20 lid 2, for a partner for the whole year, replaces € 9.680 by
**€ 19.360** in onderdelen a and b, and replaces € 166 by **€ 332** in
onderdeel a.

Because `1,65% × € 9.680 = € 159,72 < € 166` (and for partners
`1,65% × € 19.360 = € 319,44 < € 332`), the drempel **drops** at the
boundary. A single taxpayer with verzamelinkomen € 9.680 has drempel
€ 166; at € 9.681 the drempel is `1,65% × € 9.681 = € 159,7365`, a
**€ 6,2635 drop** for € 1 more income. For **380 consecutive whole-euro
incomes** (€ 9.681 through € 10.060) onderdeel b stays strictly below
€ 166. With € 500 of specifieke zorgkosten of art. 6.17 lid 1 onderdeel a
(so art. 6.19 does not increase them), € 1 more gross income raises the
deduction by € 6,2635, lowers belastbaar inkomen by € 5,2635, and lowers
Box 1 tax.

Partners: at € 19.360 the drempel is € 332; at € 19.361 it is
`1,65% × € 19.361 = € 319,4565`, a **€ 12,5435 drop**. For **761
consecutive whole-euro incomes** (€ 19.361 through € 20.121) onderdeel b
stays strictly below € 332.

Onderdeel c already writes `1,65% van € 51.411` rather than a separate
euro amount, so the b/c boundary is continuous for any positive upper
threshold.

Art. 10.1 lid 1 replaces the amounts mentioned in art. 6.20 each year.
The percentages 1,65% and 5,75% are not amounts. Independent rounding of
the first threshold and of the flat drempel is what opens the cliff.

Defect class: **conflicting figures** (the flat amount of onderdeel a
against 1,65% of the first threshold of onderdelen a and b).

## The statute

Official consolidated text, BWBR0011353, version 2026-01-01_1 (in
`sources/`) and 2026-02-21_0 (the latest consolidation on 2026-12-20; same
text for these articles). Extracts, the year table 2009-2026 and the
amending acts:
[`sources/IB2001_art6.20_zorgkostendrempel_2009-2026.txt`](../../sources/IB2001_art6.20_zorgkostendrempel_2009-2026.txt).

> **Art. 6.20 lid 1.** 1. Uitgaven voor specifieke zorgkosten worden in
> aanmerking genomen voor zover zij samen, na toepassing van de verhoging
> ingevolge artikel 6.19, meer bedragen dan: a. indien het verzamelinkomen
> vóór toepassing van de persoonsgebonden aftrek € 9.680 niet te boven
> gaat: € 166; b. indien het verzamelinkomen vóór toepassing van de
> persoonsgebonden aftrek € 9.680 te boven gaat, maar € 51.411 niet te
> boven gaat: 1,65% van het verzamelinkomen vóór toepassing van de
> persoonsgebonden aftrek; c. indien het verzamelinkomen vóór toepassing
> van de persoonsgebonden aftrek € 51.411 te boven gaat: de som van 1,65%
> van € 51.411 en 5,75% van het gedeelte van het verzamelinkomen vóór
> toepassing van de persoonsgebonden aftrek dat € 51.411 te boven gaat.

> **Art. 6.20 lid 2.** 2. Indien de belastingplichtige gedurende het gehele
> jaar een partner heeft, worden de uitgaven voor specifieke zorgkosten
> samengevoegd en geldt voor de toepassing van het eerste lid het
> gezamenlijke bedrag van de verzamelinkomens van de belastingplichtige en
> zijn partner vóór toepassing van de persoonsgebonden aftrek en wordt in
> het eerste lid, onderdeel a en onderdeel b, het bedrag van € 9.680
> vervangen door € 19.360 en wordt in het eerste lid, onderdeel a, het
> bedrag van € 166 vervangen door € 332. [...] De eerste volzin is ook van
> toepassing indien de belastingplichtige op grond van artikel 2.17,
> zevende lid, eerste volzin, geacht wordt het gehele kalenderjaar een
> partner te hebben gehad.

> **Art. 10.1 lid 1.** 1. Bij het begin van het kalenderjaar worden de in de
> artikelen 2.10, 2.10a, 2.12, 3.15, eerste lid, 3.41, 3.42, 3.47, 3.77,
> 3.87, 3.125, 3.126a, 3.127, tweede lid, 3.129, 3.133, 4.17a, 5.3, 5.5,
> 5.10,5.13, 6.17, vierde lid, 6.20, 8.11, tweede lid, eerste volzin,
> onderdeel a, 8.14a, 8.16a, 8.17, 8.18, 9.4, 9.4a en 10.7 vermelde
> bedragen, het in artikel 8.10, tweede lid, eerstvermelde bedrag, het in
> artikel 8.11, tweede lid, eerste volzin, onderdeel b, als tweede vermelde
> bedrag en het in artikel 8.11, tweede lid, eerste volzin, onderdeel c,
> als tweede vermelde bedrag bij ministeriële regeling vervangen door
> andere. Deze bedragen worden berekend door de te vervangen bedragen te
> vermenigvuldigen met de tabelcorrectiefactor en vervolgens de nodig
> geachte afronding aan te brengen. Indien in het voorafgaande jaar een
> dergelijke afronding is toegepast, kan bij vervanging worden uitgegaan
> van het niet-afgeronde bedrag.

> **Art. 6.19 lid 1.** 1. Het bedrag aan uitgaven, bedoeld in artikel 6.17,
> eerste lid, onderdelen b tot en met h, wordt verhoogd met: a. 113%,
> indien de belastingplichtige bij het begin van het kalenderjaar de
> pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de
> Algemene Ouderdomswet, heeft bereikt; b. 40%, indien de
> belastingplichtige bij het begin van het kalenderjaar de
> pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de
> Algemene Ouderdomswet, niet heeft bereikt; een en ander mits het
> verzamelinkomen vóór toepassing van de persoonsgebonden aftrek, niet te
> boven gaat het bedrag dat is genoemd in de eerste regel van de tweede
> kolom van de tabel in artikel 2.10a, eerste lid.

## Red: the counterexample (`theories/Zorgkostendrempel.v`)

Encoding. Amounts are integer cents. 1,65% and 5,75% are integers per
100 000, so a percentage of a cent amount is exact in scaled units
(1/100 000 cent). The statute states no separate rounding of those
percentages. The drempel is the current lid 1 rule after any lid 2
substitution of the first threshold and the flat amount. The QEX uses
€ 500 of uitgaven of art. 6.17 lid 1 onderdeel a, so art. 6.19 does not
apply. Belastbaar inkomen is verzamelinkomen minus that deduction, wages
only, no other persoonsgebonden aftrek. Box-1 tax is the first-bracket
rate of art. 2.10 (8,10%), which applies because both QEX taxable incomes
lie below € 38.883.

| Theorem | Statement |
|---|---|
| `zk_165_van_9680_onder_166` | 1,65% × € 9.680 < € 166 |
| `zk_165_van_19360_onder_332` | 1,65% × € 19.360 < € 332 |
| `zk_qex_drempel_anna`, `zk_qex_drempel_bram_waarde` | **QEX**: drempel € 166 at € 9.680, € 159,7365 at € 9.681 |
| `zk_qex_drempel_daling` | **QEX**: the drempel drops by € 6,2635 |
| `zk_qex_aftrek_stijgt` | **QEX**: with € 500 zorgkosten the deduction rises |
| `zk_qex_belastbaar_daling` | **QEX**: belastbaar inkomen falls by € 5,2635 |
| `zk_qex_belasting_lager` | **QEX**: Box 1 tax falls |
| `zk_qex_partner_drempel_daling` | **QEX**: partners, drop of € 12,5435 at € 19.361 |
| `zk_venster_380`, `zk_venster_lengte_single` | 380 whole euros, € 9.681 through € 10.060 |
| `zk_partner_venster_761`, `zk_venster_lengte_partner` | 761 whole euros, € 19.361 through € 20.121 |
| `zk_2009_geen_daling`, `zk_2009_165_boven_118` | 2009 has no drop |
| `zk_2010_tot_2026_daling`, `zk_zeventien_jaren` | all 17 years 2010-2026 have a strict drop |
| `zk_2022_correctie_daling` | the corrected 2022 figures still drop |
| `zk_bc_grens_b`, `zk_bc_continu_2026` | the b/c boundary is continuous |

Abstractions: the QEX expenses are onderdeel a, so art. 6.19 is idle.
Premie, heffingskortingen and the partner allocation of the joint
deduction are not modelled. Historical figures are a reading of the
1 January consolidations; the drop in each year is computed.

## History: which act introduced the wording

* **Stb. 2008, 606** (Wet tegemoetkoming chronisch zieken en gehandicapten,
  signed 29 December 2008, published 30 December 2008) art. 12 inserted
  the current art. 6.20 with hardcoded flat € 118 (≤ € 7.152) and € 236
  (partners ≤ € 14.304). Art. 27 lid 2: art. 10.1 did not apply to those
  amounts at the start of 2009. **Stb. 2008, 608** set inwerkingtreding
  at 1 January 2009. In 2009, `1,65% × 7.152 = € 118,008 ≥ € 118`, so
  there was no cliff yet.
* **Stcrt. 2009, 20620** (Bijstellingsregeling directe belastingen 2010,
  signed 10 December 2009, published 31 December 2009, in werking
  1 January 2010, art. I onderdeel U) first broke monotonicity by
  independently indexing € 7.152 → € 7.288 and € 118 → € 121
  (`1,65% × 7.288 = € 120,252 < € 121`). The toelichting: the amounts
  are multiplied by the tabelcorrectiefactor and rounded **up** to whole
  euros.
* 2013 and 2014 kept the 2012 figures: Stb. 2012, 321 art. XVIII and
  Stb. 2013, 565 art. XXXIV provided that art. 10.1 did not apply.
* Every annual replacement from 2010 through 2026 kept the cliff open,
  up to **Stcrt. 2025, 40487** (24 December 2025, in werking 1 January
  2026, art. I onderdeel Y: € 9.680 / € 166 / € 19.360 / € 332).

## Green: the proposed amendment (`theories/ZorgkostendrempelWijziging.v`)

Suggested wetswijziging:

> 1. In artikel 6.20, eerste lid, onderdeel a, van de Wet inkomstenbelasting 2001 wordt «€ 166» vervangen door «1,65% van € 9.680».
>
> 2. In artikel 6.20, tweede lid, van die wet vervalt «en wordt in het eerste lid, onderdeel a, het bedrag van € 166 vervangen door € 332».

This matches the style of onderdeel c, which already writes `1,65% van`
the upper threshold. Lid 2 already replaces € 9.680 by € 19.360 in
onderdelen a and b, so the amended onderdeel a becomes `1,65% van
€ 19.360` for partners without a separate partner amount. Onderdelen b
and c are not rewritten. Future art. 10.1 replacements of € 9.680 and
€ 51.411 then keep the drempel continuous, because onderdeel a is a
percentage of the first threshold rather than a separately rounded euro
amount.

What is proved (relative to the model of the Red file):

| Theorem | Statement |
|---|---|
| `zk_nieuw_qex_drempel_niet_lager` | **QEX resolved**: at € 9.681 the drempel is not below the drempel at € 9.680 |
| `zk_nieuw_qex_aftrek_niet_hoger`, `zk_nieuw_qex_belastbaar_niet_lager` | the deduction does not rise and belastbaar inkomen does not fall |
| `zk_nieuw_qex_partner_niet_lager` | **QEX resolved**: partners, € 19.361 is not below € 19.360 |
| `zk_nieuw_monotoon` | globally monotone for all incomes and any `0 <= g1 <= g2` |
| `zk_nieuw_monotoon_2026`, `zk_nieuw_monotoon_partner_2026` | the 2026 single and partner rules are monotone |
| `zk_nieuw_gelijk_single`, `zk_nieuw_gelijk_partner` | identical to the current statute for `y > 9680` (single) and `y > 19360` (partners) |
| `zk_nieuw_onder_a_lager_dan_flat` | at the first threshold the amended drempel is 1,65% of € 9.680, below the printed € 166 |

Nothing is claimed about incomes at or below the first threshold being
unchanged: the amendment lowers that drempel from € 166 to € 159,72
(partners: € 332 to € 319,44).

### Lint (against the BWB XML, `make lint`, lines `2026-12-20` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml` and against a fresh
download of 2026-02-21_0 (same text for arts. 6.20 and 10.1). Result: **all pass**.

* art. 6.20 lid 1 onderdeel a: «indien het verzamelinkomen vóór toepassing
  van de persoonsgebonden aftrek € 9.680 niet te boven gaat: € 166»
  occurs exactly once;
* onderdeel b: «1,65% van het verzamelinkomen vóór toepassing van de
  persoonsgebonden aftrek» occurs exactly once;
* onderdeel c: «de som van 1,65% van € 51.411 en 5,75% van het gedeelte
  van het verzamelinkomen vóór toepassing van de persoonsgebonden aftrek
  dat € 51.411 te boven gaat» occurs exactly once;
* art. 6.20 lid 2: «en wordt in het eerste lid, onderdeel a, het bedrag
  van € 166 vervangen door € 332» and «het bedrag van € 9.680 vervangen
  door € 19.360» each occur exactly once;
* art. 10.1 lid 1: «6.20» occurs exactly once.

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=<Green commit 3821a9a>`: every statement unchanged, 795 statements of
that commit, 803 now):

* **The drempel as a schema.** `zk_drempel_schema` takes a flag `pct_a`.
  False is the current rule: onderdeel a is the flat amount. True is the
  amended rule: onderdeel a is 1,65% of the first threshold. The current
  `zk_drempel_met` is the instance `pct_a = false`
  (`zk_drempel_met_schema`). The amended `zk_drempel_nieuw_met` is the
  instance `pct_a = true` (`zk_drempel_nieuw_met_schema`).
* **Band lemmas of the schema.** `zk_schema_a_flat`, `zk_schema_a_pct`,
  `zk_schema_b` and `zk_schema_c` characterise the three onderdelen.
  The Red and Green band lemmas are those lemmas applied to the two
  instances.
* **Agreement above the first threshold.** `zk_schema_gelijk_boven_g1`:
  above `g1` the schema does not look at the flag or at the flat amount.
  `zk_nieuw_gelijk_boven_g1` is that lemma.
* **The drop as a comparison of two figures.** `zk_daling_iff`: one euro
  above the first threshold the drempel drops exactly when 1,65% of that
  next euro still lies below the flat amount.

* **Checks.** Build, `make check-admits`, `make audit` (477 headline, 803
  overall, all closed; unique names pass, 1512 names), `make lint` and
  `make quotes` on this write-up (5 of 5) pass.

## Second reading

A separate re-read on 2026-12-20 against freshly downloaded official texts
(BWBR0011353 versions 2009-01-01_0 through 2026-01-01_0, plus 2022-04-01_0,
2026-01-01_1 and 2026-02-21_0; Stb. 2008, 606, Stb. 2008, 608, Stb. 2012, 321,
Stb. 2013, 565, Stcrt. 2009, 20620 through Stcrt. 2025, 40487, Stcrt. 2012, 26314,
Stcrt. 2013, 35144 and Stcrt. 2022, 8534, from
repository.officiele-overheidspublicaties.nl), and against
`sources/BWBR0011353_2026-01-01_1.xml`:

* the statute quotes of this write-up: verbatim (`make quotes`, 5 of 5
  fragments, against the copy in `sources/`; 2026-02-21_0 has the same text
  for arts. 6.19, 6.20 and 10.1);
* the lint of the amendment against 2026-01-01_1: all pass; 2026-02-21_0
  has the same text for arts. 6.20 and 10.1;
* Stb. 2008, 606 art. 12 and art. 27; Stb. 2008, 608 enig artikel;
  Stcrt. 2009, 20620 art. I onderdeel U; the later bijstellingsregelingen
  listed in the source extract; the 2013 and 2014 freezes; Stcrt. 2022, 8534
  art. I; Stcrt. 2025, 40487 art. I onderdeel Y: each confirmed in the
  official XML.

Not re-checked by a second reading: the BWB versions between the dates
above (not downloaded), and any consolidatie after 2026-02-21_0.

## Provenance of the findings

* **proved in Rocq**: the 2026 single and partner QEX (drempel drop,
  deduction increase, belastbaar-inkomen drop, Box 1 tax drop); the
  windows of 380 and 761 whole euros; 2009 has no drop and 2010-2026 do;
  continuity of the b/c boundary; the fix (QEX resolved, global
  monotonicity for any `0 <= g1 <= g2`, agreement above the first
  threshold), relative to the model above.
* **second reading**: statute quotes, the lint, the Staatsblad and
  Staatscourant texts listed above, and the year table of the amounts.
* **reading**: that independent rounding of the first threshold and of
  the flat drempel is what opens the cliff; that the 2022 lid 2 amount
  € 16.186 already assumed € 8.093.

## Not checked

The memorie van toelichting of the Wet tegemoetkoming chronisch zieken en
gehandicapten (Kamerstukken 31 706) was not read. The memories of the
annual Bijstellingsregelingen were read only for the rounding sentence of
Stcrt. 2009, 20620 and the freeze sentences of 2013 and 2014. No case law,
Belastingdienst practice or literature was searched. No claim is made
about how a court would treat an aanslag in the window.

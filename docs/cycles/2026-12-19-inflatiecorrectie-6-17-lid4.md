# Cycle 14 (2026-12-19): art. 10.1 lid 1 Wet IB 2001 indexes the amounts of art. 6.17 lid 4, and lid 4 has none

Based directly on `main`. At the start of this cycle PRs #1 to #15 were merged
and no pull request was open (checked with `gh pr list`). Base commit `7cbb006`.

The defect was given as a hunch and checked against the official XML before
anything was encoded. Two figures in that hunch needed a correction from the
sources. The 2025 third threshold of the extra-gezinshulp table is € 78.189,
not € 78.198 (BWBR0011353 2025-01-01_0 and Stcrt. 2024, 38492 art. I
onderdeel Z). The QEX uses the first threshold only, so it is unaffected.
And the correction announced in Stcrt. 2025, 40487 is no longer only a bill:
Stb. 2026, 376 art. I onderdeel E prints the same replacement, in werking
1 January 2027, with terugwerkende kracht to 1 January 2025. On 2026-12-19
that Act is published and not yet in force, and the latest BWB consolidation
(2026-02-21_0) still reads `6.17, vierde lid`.

## Read: the defect in plain language

Art. 10.1 lid 1 is the annual inflation correction. At the start of the
calendar year the amounts mentioned in a list of articles are replaced, by
ministerial regulation, by amounts obtained by multiplying by the
tabelcorrectiefactor and rounding. One item on that list is `6.17, vierde lid`.

Art. 6.17 is the list of uitgaven voor specifieke zorgkosten. Extra gezinshulp
is onderdeel f of lid 1. Lid 3 says when gezinshulp is extra: the expenses
above a drempel that depends on the verzamelinkomen before persoonsgebonden
aftrek. The 2026 table is:

* not more than € 39.701: 0%;
* more than € 39.701 and not more than € 59.549: 1%;
* more than € 59.549 and not more than € 79.387: 2%;
* more than € 79.387: 3%.

Those three euro amounts are the amounts of art. 6.17 that an inflation
correction has to replace. They stand in **lid 3**.

Lid 4 does something else. If the taxpayer has a partner for the whole year,
the gezinshulp expenses are added together and lid 3 uses the joint
verzamelinkomen. Lid 4 mentions **no euro amount**. A mechanical count of
`€` in the 2026 text of art. 6.17 finds amounts only in lid 3 (the three
thresholds), lid 6 (€ 0,23 per kilometre) and lid 7 (€ 925 per year). Lid 4
has none.

So the mandate in art. 10.1 lid 1 to replace the amounts of `6.17, vierde lid`
acts on an empty set. Read as written, art. 10.1 lid 1 does not authorise
replacing the three thresholds of lid 3. From 2009-01-01 through 2024 the
same sentence cited `6.17, derde lid`. On 1 January 2025 that citation became
`vierde lid`.

The published consolidations of 2025 and 2026 nevertheless print an indexed
lid 3 table. Stcrt. 2025, 40487 replaced the 2026 table and its toelichting
says the citation is "evident per abuis". The defect in the statute as
written is the vacuous delegation. The QEX is the euro gap between the 2025
table, which a replacement of the (non-existent) amounts of lid 4 would
leave standing, and the 2026 table.

QEX: a single taxpayer in 2026, no partner, verzamelinkomen before
persoonsgebonden aftrek € 39.500, documented gezinshulp expenses € 1.000.
Under the 2025 thresholds (€ 39.102 / € 58.650 / € 78.189) the income is
above € 39.102, so the drempel is 1% = € 395 and € 605 is extra. Under the
2026 thresholds (€ 39.701 / € 59.549 / € 79.387) the income is not above
€ 39.701, so the drempel is 0% and € 1.000 is extra. The gap is € 395.

Defect class: **reference** (a citation of a lid that does not contain the
amounts the sentence is written to replace), with the effect of a vacuous
delegation.

## The statute

Official consolidated text, BWBR0011353, version 2026-01-01_1 (in
`sources/`) and 2026-02-21_0 (the latest consolidation on 2026-12-19; same
text for these articles). Extracts, the year table 2009-2026 and the
amending acts:
[`sources/IB2001_art10.1_6.17_inflatiecorrectie_2009-2026.txt`](../../sources/IB2001_art10.1_6.17_inflatiecorrectie_2009-2026.txt).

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

> **Art. 6.17 lid 3.** 3. Gezinshulp wordt als extra aangemerkt voor zover
> de uitgaven voor gezinshulp meer bedragen dan het bedrag dat volgt uit de
> volgende tabel. Bij een verzamelinkomen vóór toepassing van de
> persoonsgebonden aftrek van meer dan maar niet meer dan wordt gezinshulp
> geacht extra te zijn voor zover de uitgaven voor gezinshulp meer bedragen
> dan het in deze kolom vermelde percentage van het verzamelinkomen vóór
> toepassing van de persoonsgebonden aftrek.

The table itself, as printed in the XML of lid 3: not more than € 39.701,
0%; then € 39.701 to € 59.549, 1%; then € 59.549 to € 79.387, 2%; above
€ 79.387, 3%. `make quotes` checks running text, not table cells; the lint
of lid 3 prints the four rows.

> **Art. 6.17 lid 4.** 4. Indien de belastingplichtige gedurende het gehele
> jaar een partner heeft, worden de uitgaven voor gezinshulp samengevoegd
> en geldt voor de toepassing van het derde lid het gezamenlijke bedrag van
> de verzamelinkomens van de belastingplichtige en zijn partner vóór
> toepassing van de persoonsgebonden aftrek. De eerste volzin is ook van
> toepassing indien de belastingplichtige op grond van artikel 2.17,
> zevende lid, eerste volzin, geacht wordt het gehele kalenderjaar een
> partner te hebben gehad.

> **Art. 6.17 lid 5.** 5. Uitgaven voor extra gezinshulp worden slechts in
> aanmerking genomen voor zover zij blijken uit gedagtekende facturen
> waarin op duidelijke en overzichtelijke wijze de naam en het adres van
> de gezinshulp zijn vermeld.

> **Art. 6.17 lid 6.** 6. De uitgaven, bedoeld in het eerste lid,
> onderdelen b en i, worden in aanmerking genomen, indien wordt gereisd:
> a. per auto anders dan per taxi: voor € 0,23 per kilometer, vermeerderd
> met de parkeer-, veer- en tolgelden; b. op andere wijze: voor de
> werkelijke kosten.

> **Art. 6.17 lid 7.** 7. De uitgaven, bedoeld in het eerste lid,
> onderdeel c, worden in aanmerking genomen voor € 925 per jaar.

## Red: the counterexample (`theories/InflatiecorrectieGezinshulp.v`)

Encoding. Art. 6.17 is a table of its ten leden and the euro amounts each
lid mentions (`ig_617_2026`). Distances in lid 1 (100 meter, 10 kilometer)
are not euro amounts. Art. 10.1 lid 1 cites lid 4 of that article
(`ig_101_lid_van_617`). Indexation is any function on the amounts of the
cited lid: vacuity does not depend on the tabelcorrectiefactor or the
rounding. The other citations of art. 10.1 lid 1 are a list of strings.
Lid 3 is a table of three thresholds; the percentage is 0, 1, 2 or 3 and
the drempel is that percentage of the verzamelinkomen in cents, divided by
100. For the QEX the division is exact. Lid 4 (partner for the whole year)
and lid 5 (invoices) are inputs of the case.

The 2025 table is a separate definition, used only for the QEX. The 2026
consolidation already prints the indexed table.

| Theorem | Statement |
|---|---|
| `ig_tien_leden` | art. 6.17 has ten leden |
| `ig_lid3_drie_drempels` | lid 3 has € 39.701, € 59.549 and € 79.387 |
| `ig_lid4_geen_bedragen` | lid 4 has no euro amount |
| `ig_lid6_023`, `ig_lid7_925` | lid 6 has € 0,23; lid 7 has € 925 |
| `ig_lid4_vacuous` | **vacuity**: for every function on cents, indexing lid 4 leaves the (empty) list of amounts unchanged |
| `ig_101_indexeert_niets` | art. 10.1 lid 1 as written replaces no amount of art. 6.17 |
| `ig_101_niet_lid3`, `ig_101_laat_lid3_staan` | the citation is not lid 3, and the amounts it reaches are not the three thresholds |
| `ig_qex_2025` | **QEX**: under the 2025 table the deduction is € 605 |
| `ig_qex_2026` | **QEX**: under the 2026 table the deduction is € 1.000 |
| `ig_qex_kloof` | **QEX**: the gap is € 395 |
| `ig_qex_drempel_2025`, `ig_qex_drempel_2026` | the drempels are € 395 and € 0 |

Abstractions: the table of amounts per lid is a reading of the official
text. The statute states no separate rounding of the percentage of lid 3.
The partner of lid 4 and the invoices of lid 5 stay inputs. The rest of
afdeling 6.5, and the set-off of the persoonsgebonden aftrek, are not
modelled.

## History: which act introduced the wording

* From 2009-01-01_0 through 2024-04-30_0, art. 10.1 lid 1 cites
  `6.17, derde lid`. Lid 4 has no euro amount in every version opened.
  The lid 3 table is replaced each year.
* **Stb. 2024, 434** (Wet van 18 december 2024 tot wijziging van enkele
  belastingwetten en enige andere wetten, Belastingplan 2025; signed
  18 December 2024, published 23 December 2024), in werking 1 January 2025
  by art. LXV lid 1. Art. I **onderdeel M** amends art. 6.17: it
  reletters onderdelen, inserts a new lid 7 (€ 925) and renumbers lids 7
  to 9 as 8 to 10. It does **not** renumber lid 3 as lid 4. Art. I
  **onderdeel S**: "In artikel 10.1, eerste lid, wordt «6.17, derde lid»
  vervangen door «6.17, vierde lid»". The memorie van toelichting
  (Kamerstukken II 2024/25, 36 602, nr. 3) describes onderdeel S as "een
  aanpassing aan de voorgestelde vernummering van artikel 6.17, derde
  lid". That vernummering is not in onderdeel M.
* **Stcrt. 2024, 38492** (Bijstellingsregeling directe belastingen 2025)
  art. I onderdeel Z still replaced the lid 3 table for 2025
  (€ 39.102 / € 58.650 / € 78.189), after the citation had already become
  `vierde lid`.
* **Stcrt. 2025, 40487** (Bijstellingsregeling directe belastingen 2026,
  24 December 2025, in werking 1 January 2026) art. I onderdeel X replaces
  the lid 3 table with € 39.701 / € 59.549 / € 79.387. The toelichting:
  "In artikel 10.1, eerste lid, Wet IB 2001 wordt evident per abuis
  verwezen naar het vierde lid in plaats van het derde lid van artikel
  6.17 Wet IB 2001. In deze regeling wordt daarom een beperkte indexatie
  toegepast op de bedragen in de in artikel 6.17, derde lid, Wet IB 2001
  opgenomen tabel." Footnote 3: a correction of the citation is included
  in the bill Fiscale verzamelwet 2027.
* **Stb. 2026, 376** (Fiscale verzamelwet 2027, signed 28 October 2026,
  published 11 November 2026) art. I onderdeel E is that correction:
  "In artikel 10.1, eerste lid, wordt «6.17, vierde lid» vervangen door
  «6.17, derde lid»." Art. XXIX lid 1: in werking 1 January 2027;
  onderdeel c: artikel I onderdeel E "terugwerkt tot en met 1 januari
  2025". On 2026-12-19 the Act is not yet in force. No 2027 consolidation
  is in the BWB manifest of that day.

So: the wrong citation dates from Stb. 2024, 434 art. I onderdeel S. The
text in force on 2026-12-19 still has it.

## Green: the proposed amendment (`theories/InflatiecorrectieGezinshulpWijziging.v`)

Suggested wetswijziging:

> In artikel 10.1, eerste lid, van de Wet inkomstenbelasting 2001 wordt «6.17, vierde lid» vervangen door «6.17, derde lid».

This is the citation art. 10.1 lid 1 had through 2024, and the wording
Stb. 2026, 376 art. I onderdeel E already prints for 2027. Lid 3, lid 4
and the other articles of art. 10.1 are not rewritten.

What is proved (relative to the model of the Red file):

| Theorem | Statement |
|---|---|
| `ig_nieuw_verwijst_lid3`, `ig_nieuw_lid3_drie` | the amended citation is lid 3, and it reaches the three thresholds |
| `ig_nieuw_niet_vacuous`, `ig_nieuw_index_wijzigt` | the mandate is no longer vacuous: doubling the amounts of lid 3 changes the list |
| `ig_nieuw_qex` | **QEX resolved**: the deduction on the 2026 table is € 1.000 |
| `ig_nieuw_lid4_onaangetast`, `ig_nieuw_lid6_onaangetast`, `ig_nieuw_lid7_onaangetast` | lid 4, lid 6 (€ 0,23) and lid 7 (€ 925) are not the cited lid, and their amounts stay as printed |
| `ig_nieuw_andere_leden`, `ig_nieuw_index_lokaal` | every lid other than lid 3 is outside the amended citation |
| `ig_nieuw_overige_gelijk` | every other citation of art. 10.1 lid 1 is unchanged |

Nothing is claimed about whether the Belastingdienst already applies the
indexed table (the 2026 consolidation prints it). Nothing is claimed about
the inwerkingtreding of Stb. 2026, 376.

### Lint (against the BWB XML, `make lint`, lines `2026-12-19` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml` and against a fresh
download of 2026-02-21_0 (same text for arts. 6.17 and 10.1). Result: **all pass**.

* art. 10.1 lid 1: the anchor «6.17, vierde lid» occurs exactly once;
* art. 6.17 lid 3: «Gezinshulp wordt als extra aangemerkt voor zover de
  uitgaven voor gezinshulp meer bedragen dan het bedrag dat volgt uit de
  volgende tabel.» occurs exactly once; the four table rows are the 2026
  thresholds;
* art. 6.17 lid 4: «worden de uitgaven voor gezinshulp samengevoegd en
  geldt voor de toepassing van het derde lid» occurs exactly once;
* art. 6.17 lid 5, lid 6 («€ 0,23 per kilometer») and lid 7 («€ 925 per
  jaar») each exist, and each anchor occurs exactly once.

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=<Green commit b4563ad>`: every statement unchanged, 730 statements of
that commit, 736 now):

* **The cited lid as a parameter.** `ig_101_bedragen_met` takes the lid of
  art. 6.17 that art. 10.1 lid 1 cites. The current rule is the instance
  lid 4 (`ig_101_bedragen_is_met`). The amended rule is the instance lid 3
  (`ig_101_bedragen_nieuw_met`).
* **Vacuity from an empty list.** `ig_vacuous_van_leeg`: if a lid has no
  euro amount, every function on cents leaves that list unchanged.
  `ig_lid4_vacuous` is that lemma applied to lid 4.
* **The first two rows of the table.** `ig_pct_tot_d1` and `ig_pct_tot_d2`
  characterise the 0% and 1% rows. `ig_drempel_tot_d1`: at or below the
  first threshold the drempel is 0. The Green drempel of the QEX is that
  lemma, not a second `vm_compute` of the whole table.
* **The Green lid 3 amounts** are `ig_lid3_drie_drempels` through the
  parameter, not a second unfolding of the table of leden.

* **Checks.** Build, `make check-admits`, `make audit` (456 headline, 736
  overall, all closed; unique names pass, 1408 names), `make lint` and
  `make quotes` on this write-up (6 of 6) pass.

## Second reading

A separate re-read on 2026-12-19 against freshly downloaded official texts
(BWBR0011353 versions 2009-01-01_0 through 2026-01-01_0, plus 2024-04-30_0,
2025-01-01_4, 2026-01-01_1 and 2026-02-21_0; Stb. 2024, 434, Stcrt. 2024,
38492, Stcrt. 2025, 40487 and Stb. 2026, 376, from
zoek.officielebekendmakingen.nl), and against
`sources/BWBR0011353_2026-01-01_1.xml`:

* the statute quotes of this write-up: verbatim (`make quotes`, 6 of 6
  fragments, against the copy in `sources/`; 2026-02-21_0 has the same text
  for arts. 6.17 and 10.1);
* the lint of the amendment against 2026-01-01_1: all pass; 2026-02-21_0
  has the same text for arts. 6.17 and 10.1;
* Stb. 2024, 434 art. I onderdelen M and S and art. LXV lid 1; Stcrt. 2024,
  38492 art. I onderdeel Z; Stcrt. 2025, 40487 art. I onderdeel X and the
  quoted toelichting; Stb. 2026, 376 art. I onderdeel E and art. XXIX:
  each confirmed in the official XML.

Not re-checked by a second reading: the BWB versions between the dates
above (not downloaded), and any consolidatie after 2026-02-21_0.

## Provenance of the findings

* **proved in Rocq**: vacuity of indexing lid 4; that art. 10.1 lid 1 as
  written does not reach the three thresholds of lid 3; the QEX (€ 605
  against € 1.000, gap € 395); the fix (citation of lid 3, three amounts,
  QEX € 1.000, other leden and other citations of art. 10.1 unchanged),
  relative to the model above.
* **second reading**: statute quotes, the lint, the Staatsblad and
  Staatscourant texts listed above, and the year table of the citation.
* **reading**: that the MvT's "vernummering van artikel 6.17, derde lid"
  does not match onderdeel M; that the minister indexed lid 3 in 2025 and
  2026 despite the citation; that Stb. 2026, 376 is the correction and is
  not yet in force.

## Not checked

The memorie van toelichting of Belastingplan 2025 was read only for the
sentence on onderdeel S. The rest of Kamerstukken 36 602, the
Raad van State advice on the Fiscale verzamelwet 2027, and the Kamerstukken
of that Act were not read beyond the enacted text of Stb. 2026, 376. No
case law, Belastingdienst practice or literature was searched. No claim is
made about how a court would treat a 2025 or 2026 aanslag that used the
indexed table while art. 10.1 lid 1 cited lid 4.

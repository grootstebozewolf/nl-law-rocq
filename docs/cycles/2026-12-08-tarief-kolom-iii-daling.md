# Cycle 3 (2026-12-08): one euro more income, less tax (art. 2.10, 2.10a, 2.12 Wet IB 2001)

Stacked on PR #4 (cycle 2, branch `cycle/2026-12-07-specificatie-5-16-kwade-trouw`,
still open when this cycle started), which is based on `main` after PRs #1-#3.

Picking rule (adopted 2026-12-08): prefer a known income-tax finding of the
repository turned into a proper Red case. `Box1.v` has recorded since slice 1
that column III of art. 2.10 is a rounded-down figure ("Finding 1") and that
the literal tariff is therefore not monotone. No earlier cycle logged it as a
defect, proposed a fix, or checked where the rounding comes from. That is
this cycle.

Statute text: Wet IB 2001 (BWBR0011353), official XML version 2026-01-01_1
in `sources/` (the 2026-02-21_0 consolidation has the same text for these
articles). History: `sources/IB2001_art2.10-2.12_kolomIII_2002-2026.txt`
(new in this cycle) has art. 2.10, 2.10a and 2.12 from the first BWB version
of every year 2002-2026, the original text in Stb. 2000, 215, art. XLVI of
the Belastingplan 2026 (Stb. 2025, 444) and the 2026 indexation regulation
(Stcrt. 2025, 40487).

## Read: the defect in plain language

The box-1 table says: in row 2, the tax is "het in kolom III vermelde
bedrag" (€ 3.149) plus 37,56% of the income above € 38.883. Column III is
meant to be the tax on the first € 38.883, i.e. 8,10% x 38.883 =
**€ 3.149,523**. The legislator itself said so for 2026: art. XLVI of the
Belastingplan 2026 orders that the column III amounts become "de bedragen
die [...] voortvloeien uit de [...] in de kolommen I en II van die tabellen
vermelde bedragen en de in kolom IV van die tabel vermelde percentages". The
printed figure is that amount rounded **down** to whole euros.

So the table drops by 52,3 cent at € 38.883. Anna with a taxable box-1
income of € 38.883 owes € 3.149,523; Bram with € 38.884 owes € 3.149 +
0,3756 = € 3.149,3756, **14,74 cent less** for one euro more. The same
happens at the second boundary (€ 78.426, 35,08 cent drop, visible only
below one euro of extra income), in art. 2.10a for those born before 1946
(at € 41.123 the drop is 96,3 cent: € 41.124 and € 41.125 both owe less
than € 41.123, by 58,74 and 21,18 cent), and in box 2, art. 2.12
(24,5% x 68.843 = € 16.866,535, printed € 16.866: € 68.844 owes 22,5 cent
less than € 68.843).

The amounts are small, but it is a step that gives a wrong answer for a
realistic case: the tariff is presented and legislated as progressive
(each extra euro taxed at the row's rate) and the legislature's own
instruction (art. XLVI) says column III follows from columns I, II and IV.
More income lowering the tax contradicts both.

It is systematic, not a 2026 slip: every year checked (2001 original text,
and the first version of each year 2002-2026) prints column III rounded down
where the exact amount has cents (2001: 3,00% x 14.363 = 430,89, printed
430; 2010: 2,30% x 18.218 = 419,01, printed 419; 2025: 8,17% x 38.441 =
3.140,63, printed 3.140).

Class: **conflicting figures** (column III against columns I, II and IV of
the same table).

## Statute

> **Art. 2.10 lid 1 Wet IB 2001.** De belasting op het belastbare inkomen
> uit werk en woning (afdeling 3.1 respectievelijk afdeling 7.2) wordt
> bepaald aan de hand van de volgende tabel. Bij een belastbaar inkomen uit
> werk en woning van meer dan maar niet meer dan bedraagt de belasting het
> in kolom III vermelde bedrag, vermeerderd met het bedrag dat wordt
> berekend door het in kolom IV vermelde percentage te nemen van het
> gedeelte van het belastbare inkomen uit werk en woning dat het in kolom I
> vermelde bedrag te boven gaat
>
> | I | II | III | IV |
> |---|---|---|---|
> | - | € 38.883 | – | 8,10% |
> | € 38.883 | € 78.426 | € 3.149 | 37,56% |
> | € 78.426 | – | € 18.001 | 49,50% |

Art. 2.10a lid 1 has the same sentence ("In afwijking van artikel 2.10 wordt
voor de belastingplichtige die geboren is vóór 1 januari 1946 ...") with
rows (-, € 41.123, –, 8,10%), (€ 41.123, € 78.426, € 3.330, 37,56%),
(€ 78.426, –, € 17.341, 49,50%). Art. 2.12 (box 2) has the same sentence
for "belastbaar inkomen uit aanmerkelijk belang" with rows (–, € 68.843, –,
24,5%), (€ 68.843, –, € 16.866, 31%).

> **Art. XLVI Belastingplan 2026 (Stb. 2025, 444).** Na toepassing van de
> artikelen I, onderdeel A, en III, onderdeel B, artikel 10.1 van de Wet
> inkomstenbelasting 2001 en de artikelen 20a, tweede lid, en 20b, tweede
> lid, van de Wet op de loonbelasting 1964 bij het begin van het
> kalenderjaar 2026 worden de bedragen in kolom III van de tabellen in de
> artikelen 2.10, eerste lid, en 2.10a, eerste lid, van de Wet
> inkomstenbelasting 2001 en in de artikelen 20a, eerste lid, en 20b, eerste
> lid, van de Wet op de loonbelasting 1964 bij ministeriële regeling
> gewijzigd in de bedragen die na toepassing van die bepalingen voortvloeien
> uit de bij het begin van het kalenderjaar 2026 in de kolommen I en II van
> die tabellen vermelde bedragen en de in kolom IV van die tabel vermelde
> percentages.

Context: art. 10.1 lid 1 IB 2001 (yearly indexation of "de in de artikelen
2.10, 2.10a, 2.12 [...] vermelde bedragen [...] en vervolgens de nodig
geachte afronding aan te brengen") is the general power under which the
column III amounts are rounded.

## QEX

`theories/TariefKolomIII.v`. `tabel3` / `tabel2` are the literal sentence,
row chosen by "meer dan [I] maar niet meer dan [II]", exact in units of
1/100 000 cent; `art_2_10` is proved equal to the existing `Box1.ib_box1`
(`art_2_10_is_ib_box1`).

* `kolomIII_onder_vorige_regel_2026`: all five column III amounts (2.10 rows
  2 and 3, 2.10a rows 2 and 3, 2.12 row 2) are below the tax at the top of
  the previous row.
* `qex_2_10_bram_betaalt_minder`: Bram (€ 38.884) owes less box-1 tax than
  Anna (€ 38.883); `qex_2_10_verschil`: 14,74 cent.
* `qex_2_10_netto_ook_lager`: also after the premie volksverzekeringen
  (capped at € 38.883) and both heffingskortingen (`Combined.net`).
* `huidig_2_10_daling_na_b1`, `huidig_2_10_daling_na_b2`: every income
  1-139 cent above € 38.883, and 1-70 cent above € 78.426, owes less than
  the boundary income.
* `qex_2_10a_meer_inkomen_minder_belasting` (58,74 and 21,18 cent) and
  `qex_2_12_meer_inkomen_minder_belasting` (22,5 cent).

Abstractions: incomes in the QEX are whole euros, so rounding of the income
does not matter. Art. 2.10 lid 2 / 2.10a lid 2 (grondslagverminderende
posten) is not modelled; it adds to "het op basis van het eerste lid
bepaalde bedrag" and so keeps the drop. Whether the final assessment is
rounded to whole euros (which would hide a drop of cents unless it crosses
a euro) was **not checked**: the defect is in the amount that art. 2.10 lid 1
calls "de belasting".

## Amending act behind the wording

* **The sentence** ("het in kolom III vermelde bedrag, vermeerderd met [...]
  dat het in kolom I vermelde bedrag te boven gaat") is unchanged since the
  original Wet inkomstenbelasting 2001, **Stb. 2000, 215** (Kamerstukken
  26727), in force 1 January 2001. The 2001 table already had a rounded-down
  column III (3,00% x 14.363 = 430,89, printed € 430).
* **The 2026 figures** € 3.149 / € 18.001 / € 3.330 / € 17.341 / € 16.866
  were set by the ministerial indexation regulation **Stcrt. 2025, 40487**
  (24 December 2025, art. I, onderdelen A-C), in force 1 January 2026, under
  art. 10.1 IB 2001 and art. XLVI of the **Belastingplan 2026, Stb. 2025, 444**
  (23 December 2025, Kamerstukken 36812), which changed the rates and the
  limit of the last row. Both are listed in the BWB metadata of art. 2.10 for
  version 2026-01-01.

Labels: the drops and their sizes are **proved in Rocq**. The quotes, the
year-by-year history and the attribution to Stb. 2000, 215, Stb. 2025, 444 and
Stcrt. 2025, 40487 are **reading**.

## Green: proposed amendment

### Suggested wetswijziging

> **Artikel I.** De Wet inkomstenbelasting 2001 wordt als volgt gewijzigd:
>
> A. In de tabel in artikel 2.10, eerste lid, wordt in de kop boven de
> kolommen III en IV na "dat het in kolom I vermelde bedrag te boven gaat"
> ingevoegd: ", doch ten minste het bedrag dat de voorgaande regel van de
> tabel oplevert bij een belastbaar inkomen uit werk en woning gelijk aan
> het in kolom I vermelde bedrag".
>
> B. In de tabel in artikel 2.10a, eerste lid, wordt in de kop boven de
> kolommen III en IV na "dat het in kolom I vermelde bedrag te boven gaat"
> ingevoegd: ", doch ten minste het bedrag dat de voorgaande regel van de
> tabel oplevert bij een belastbaar inkomen uit werk en woning gelijk aan
> het in kolom I vermelde bedrag".
>
> C. In de tabel in artikel 2.12 wordt in de kop boven de kolommen III en
> IV na "dat het in kolom I vermelde bedrag te boven gaat" ingevoegd:
> ", doch ten minste het bedrag dat de voorgaande regel van de tabel
> oplevert bij een belastbaar inkomen uit aanmerkelijk belang gelijk aan het
> in kolom I vermelde bedrag".
>
> **Artikel II.** De Wet op de loonbelasting 1964 wordt als volgt gewijzigd:
> in de tabellen in artikel 20a, eerste lid, en artikel 20b, eerste lid,
> wordt in de kop boven de kolommen III en IV na "dat het in kolom I vermelde
> bedrag te boven gaat" ingevoegd: ", doch ten minste het bedrag dat de
> voorgaande regel van de tabel oplevert bij een belastbaar loon gelijk aan
> het in kolom I vermelde bedrag".

Effect: the tables, the figures and the indexation (art. 10.1 IB 2001,
art. 20a lid 2 / 20b lid 2 LB 1964) stay as they are, and column III may stay
in whole euros. Just above a boundary, where the rounded row would drop
below the previous row's top, the tax stays at that top until the row
catches up (for 2.10: 139 cent above € 38.883, 70 cent above € 78.426). It
keeps working whatever rounding a future indexation applies.

Alternative considered and not proposed: print column III in cents, rounded
**up** (€ 3.149,53). That also removes the drop, but it changes the tax of
every taxpayer above the first boundary and has to be redone correctly every
year; the minimum above changes nothing outside the windows.

### What is proved (`theories/TariefKolomIIIWijziging.v`, all **proved in Rocq**)

* QEX resolved: `tarief_gewijzigd_qex_2_10` (Bram owes at least what Anna
  owes; `tarief_gewijzigd_qex_2_10_gelijk`: exactly the same, and Anna's
  tax is unchanged), `tarief_gewijzigd_qex_2_10_netto` (also after
  premium and credits), `tarief_gewijzigd_qex_2_10a`, `tarief_gewijzigd_qex_2_12`.
* More income never means less tax, for the 2026 figures:
  `tarief_gewijzigd_2_10_monotoon_2026`, `..._2_10a_...`, `..._2_12_...`.
  (Names say 2026: monotonicity is proved for these figures, not for every
  conceivable table.)
* Existing behaviour kept: outside the windows the amended tax **equals**
  the current tax (`tarief_gewijzigd_2_10_gelijk_buiten_vensters`,
  `..._2_10a_...`, `tarief_gewijzigd_2_12_gelijk_buiten_venster`); inside
  them it differs (`tarief_gewijzigd_2_10_wijkt_af_in_venster`), so the
  windows are tight.
* Never below the current rule, for any figures
  (`tarief_gewijzigd_ge_huidig_3`, `_2`); the extra tax is less than the
  rounding difference of column III (`..._meer_begrensd`: 52,3 / 96,3 /
  53,5 cent); and never above the unrounded slice tariff
  (`..._niet_boven_ongerond`), so the fix cannot overcharge relative to what
  column III is meant to reproduce.
* "De voorgaande regel" read with or without that row's own new minimum
  gives the same amount for 2026 (`tarief_gewijzigd_lezingen_gelijk_2026`).

The Wet LB 1964 part (Artikel II) is **reading** only: its tables carry the
same figures as art. 2.10 and 2.10a (seen in the XML), but they are not
modelled.

### Lint against the BWB XML

`scripts/lint_amendment.py` (new; standard-library Python, run locally, not
in CI). Run on BWBR0011353 2026-01-01_1 (in `sources/`) and 2026-02-21_0
(the latest consolidation, same result), and on BWBR0002471 2026-10-08_0
(Wet LB 1964, latest consolidation, added to `sources/`):

| Target | Exists | Anchor "dat het in kolom I vermelde bedrag te boven gaat" | Where |
|---|---|---|---|
| IB art. 2.10 lid 1 | yes | verbatim, exactly once | table header cell over kolom III-IV |
| IB art. 2.10a lid 1 | yes | verbatim, exactly once | same |
| IB art. 2.12 | yes, **no leden** | verbatim, exactly once | same |
| LB art. 20a lid 1 | yes | verbatim, exactly once | same |
| LB art. 20b lid 1 | yes | verbatim, exactly once | same |

Findings of the lint, applied to the wording above:

* The operative sentence is **not body text**: it is the header of the
  table. A first draft said "second sentence of lid 1"; corrected to "in de
  kop boven de kolommen III en IV".
* Art. 2.12 has no numbered leden: "artikel 2.12, eerste lid" would cite a
  provision that does not exist (`lint_amendment.py ... 2.12 1` fails);
  cited as "artikel 2.12".
* Cross-references in the inserted text: "kolom I" exists in every table;
  every row with an amount in kolom I has a previous row ("regel 1" has
  "-"/"–" in kolom I and III, so the minimum, like column III, does not
  apply there). No new article, lid or onderdeel is created, and no
  existing reference (art. 2.10 lid 2 "het op basis van het eerste lid
  bepaalde bedrag", art. 8.1 lid 1 onder a "het in de eerste regel van de vierde kolom van
  de tabel in artikel 2.10, eerste lid, opgenomen percentage",
  art. 10.1 lid 2 "eerste regel van de tweede kolom en [...] tweede regel
  van de eerste kolom") changes meaning: the rows and columns are untouched.

Lint result: **pass** (after the two corrections above). Re-run with
`make lint` (targets in `docs/cycles/lint.tsv`).

## Second reading

A separate pass, after Green, compared every statute quote in this write-up
and in the two `.v` files, whitespace-normalised, against the official text:
BWBR0011353 2026-02-21_0 (latest consolidation; not the 2026-01-01_1 copy
used while drafting) and the Staatsblad HTML for Stb. 2025, 444 and
Stb. 2000, 215.

* Verbatim: the art. 2.10 lid 1 sentence and table, the art. 2.10a
  opening words, art. 10.1 lid 1 "en vervolgens de nodig geachte afronding
  aan te brengen", art. 2.10 lid 2 "het op basis van het eerste lid bepaalde
  bedrag", art. 10.1 lid 2 "eerste regel van de tweede kolom en in de tweede
  regel van de eerste kolom van de tabel in artikel 2.10, eerste lid", art.
  XLVI Belastingplan 2026 (whole article), and the 2001 table row
  "euro 430 (f 949)".
* Corrected: the Green draft cited "art. 8.1 onder a"; the provision is
  art. 8.1 **lid 1** onder a, and its words are "het in de eerste regel van de
  vierde kolom van de tabel in artikel 2.10, eerste lid, opgenomen
  percentage". Fixed above.
* The lint anchors and article/lid structure were re-checked on the
  2026-02-21_0 XML as well: same result.

Labels after the second reading: the statute quotes, the citations in the
amendment and the art. XLVI instruction are **second reading**; the
year-by-year history of column III and the attribution of the 2026 figures
to Stcrt. 2025, 40487 remain **reading**.

## Refactor

Statements unchanged: `make statements-diff BASE=<Green commit>` reports
every statement of the Green commit unchanged.

* New module `theories/Tarief.v`: the literal table schema (`tabel3`,
  `tabel2`), the amended schema (`tabel3_gewijzigd`, `tabel2_gewijzigd`) and
  the unrounded slice tariffs (`cont3`, `cont2`) live in one place instead of
  being split over the Red and Green files.
* Generic theorems `tabel3_gewijzigd_monotoon` / `tabel2_gewijzigd_monotoon`:
  the amended rule is monotone for **any** table with non-negative rates,
  ordered limits and (three rows) a row-2 top not below the row-1 top,
  whatever column III says, rounded or not. The three
  `tarief_gewijzigd_*_monotoon_2026` theorems are now instances (the side
  conditions are discharged by computation) instead of separate case
  splits. This is the robustness argument for the amendment: future
  indexation with any rounding keeps it monotone.
* `make lint` with `docs/cycles/lint.tsv` and `scripts/lint-cycles.sh`: the
  amendment lint of this cycle is recorded as data and re-runnable; future
  cycles add their targets there. It needs python3 and is not added to CI
  (CI uses the `rocq/rocq-prover:9.2` image; whether it ships python3 was
  not checked).
* `docs/cycles/README.md`: defect-class and provenance columns, earlier rows
  backfilled (doc-only).


Not checked: the explanatory memoranda of the Wet IB 2001 and the
Belastingplan 2026, the explanation to Stcrt. 2025, 40487, and any case law
on rounding in art. 2.10. I did not look for a stated reason for rounding
down (the obvious one, that whole euros in the table are easier and never
overcharge, fits the figures).

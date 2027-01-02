# nl-law-rocq: Dutch law, checked in Rocq

Three slices so far:

1. **Box-1 income tax 2026** (Wet IB 2001), below.
2. **Bezit en houderschap** (possession, Burgerlijk Wetboek Boek 3, Titel 5,
   art. 3:107–3:125), see [Slice 2](#slice-2-bezit-en-houderschap-bw-3107-3125).
3. **Eigendom** (ownership, Boek 5, art. 5:1–5:24), see
   [Slice 3](#slice-3-eigendom-bw-51-524).

Plus **red-green-refactor cycles** that treat the statute as a buggy codebase:
find one defect in the law (Red, a counterexample), propose the smallest
amendment that fixes it (Green), and clean up the proofs (Refactor). See
[Red-green-refactor cycles](#red-green-refactor-cycles) and
[`docs/cycles/`](docs/cycles/README.md). Twenty-eight cycles so far (the index in `docs/cycles/` lists all, with defect class and provenance; the later ones are the combinatiekorting, the ouderenkorting, art. 1.2 of the Wet IB 2001 on partners, the wage-tax arbeidskorting of art. 22a Wet LB 1964, a cross-reference in art. 10.10 Wet IB 2001 that lost its "onder 2°" and now gives Caribbean bosbedrijf assets the investeringsaftrek, art. 3.47 lid 3, which claws the investeringsaftrek back when an asset moves abroad but not when it moves into the exempt bosbedrijf, on 2026-12-17, art. 3.47 lid 3 b with lid 1, which claws back the KIA and the EIA/MIA as one although art. 3.45 excludes them separately, on 2026-12-18 art. 3.78a, whose startersaftrek bij arbeidsongeschiktheid applies where lid 4 states no amount, on 2026-12-19, art. 10.1 lid 1, which indexes the amounts of art. 6.17 lid 4 although lid 4 has none and the extra-gezinshulp thresholds stand in lid 3, on 2026-12-20, art. 6.20, whose flat zorgkostendrempel of € 166 lies above 1,65% of the € 9.680 threshold, so one euro more income lowers the drempel, on 2026-12-21, art. 10.6b lid 3, which sets the income threshold of the algemene heffingskorting by citing "artikel 8,10" while lid 1 and lid 2 cite "artikel 8.10", and, on 2026-12-22, art. 3.78, whose meewerkaftrek geldt where lid 2 states no amount below 525 hours, and, on 2026-12-23, art. 3.76 lid 4, which halves a lid 2 zelfstandigenaftrek that lid 2 grants only below the AOW age, and, on 2026-12-24, art. 10bis.1 lid 4 and art. 10bis.2 lid 6, which each apply only if the other applies after a set-off of a spaarrekening eigen woning under art. 3:265d Wft, on 2026-12-25, art. 3.41 lid 2, whose KIA drops from € 0,956 to € 0 above € 398.236, and, on 2026-12-26, art. 3.127 lid 6, which delegates rules for a "waardeaangroei" that lid 4 no longer names, and, on 2026-12-27, art. 3.42a lid 5, which lets milieu-advies costs count only for an SME defined by a regulation that is not in force, and, on 2026-12-28, art. 7.8 lid 6, whose last sentence keeps the words "aan de inhoud en de vormgeving van de inkomensverklaring" that the Fiscale verzamelwet 2026 left behind): two in the
Burgerlijk Wetboek (a circular pair 3:105/3:125, and 5:16 against 3:86) and, on
2026-12-08 and 2026-12-09, the income-tax tables themselves (one euro more
income, less tax; and a rounding that opens a 40-cent gap in the arbeidskorting),
on 2026-12-10 a vacuous provision (art. 8.14a lid 3: partners with equal
income get no combinatiekorting) and on 2026-12-11 a conflict between art. 8.16a
and 8.17 (the ouderenkorting switches off the jonggehandicaptenkorting even
when it is smaller or nihil).

## Slice 1: box-1 income tax 2026

A small Rocq formalisation of part of the **Wet inkomstenbelasting 2001**
(Dutch Income Tax Act, BWBR0011353): the box-1 tariff, the national-insurance
premium that is levied with it, and the two main tax credits, as in force on
**1 January 2026**. Every statutory formula is computed exactly and the
properties are machine-checked, with **no `Admitted` and no axioms**.

## The analogy

[Lexifina](https://x.com/mylifcc/status/2125379438607249426) (Alan Yahya)
translated US Internal Revenue Code Title 26 into Lean and "type-checked" the
tax code. The Dutch counterpart of Title 26 is the Wet IB 2001. This project
does the same for a slice of it: write the statute down literally as code,
then *prove* what it does, including the parts the legislator probably did
not intend.

## Scope

| Rule | Article | File |
|---|---|---|
| Box-1 tariff, 3 rows, literal column III base amounts | art. 2.10 lid 1 IB | `Box1.v` |
| Tariff for those born before 1946 (data + floor check) | art. 2.10a | `Params2026.v`, `AOW.v` |
| Premie volksverzekeringen (AOW/Anw/Wlz), capped premie-inkomen | art. 8 lid 3, 10, 11 Wfsv | `Box1.v` |
| Algemene heffingskorting | art. 8.10 lid 2 | `Kortingen.v` |
| Arbeidskorting, clauses a–d | art. 8.11 lid 2, first sentence | `Kortingen.v` |
| Combined credit capped at combined levy (non-refundable) | art. 8.8 (+ 8.1, 8.2) | `Combined.v` |
| Effective marginal rates per band, global step theorem | (derived) | `Marginal.v` |
| AOW-age variant (no AOW premium, credits x 17,85/35,75) | art. 8.3–8.6 IB, art. 10 lid 2 + 12 Wfsv | `AOW.v` |
| Computed examples and Belastingdienst cross-checks | | `Examples.v` |
| `Print Assumptions` audit: headline list plus every theorem, lemma and example (`scripts/audit.sh`) | | `Assumptions.v` |

**The model person** lives in the Netherlands, has wages only, no deductions,
is below AOW age for the whole year (except in `AOW.v`), and claims only the
AHK and the arbeidskorting. Then belastbaar inkomen box 1 = premie-inkomen =
verzamelinkomen = arbeidsinkomen = `y`.

**Arithmetic.** Incomes are integers in eurocents (`Z`). Every statutory
percentage has at most 3 decimals, so it is an integer "per 100 000", and
`rate * cents` is exact in units of 1/100 000 cent. Nothing is rounded except
where the statute itself writes a rounded number (column III of art. 2.10),
plus `/ S` when displaying cents and one floor at 1/100 000 cent in `AOW.v`.

## Parameters (2026) and sources

Statute text: the official consolidated XML of the Wet IB 2001, version
2026-01-01_1
(<https://repository.officiele-overheidspublicaties.nl/bwb/BWBR0011353/2026-01-01_1/xml/BWBR0011353_2026-01-01_1.xml>,
same as <https://wetten.overheid.nl/BWBR0011353/2026-01-01>). The later
2026-02-21 consolidation has the same text for arts. 2.10, 2.10a, 8.8, 8.10
and 8.11. Copies of both statutes' XML are in `sources/`.

| Parameter | Value | Source |
|---|---|---|
| Bracket 1 limit / 2 limit | € 38.883 / € 78.426 | art. 2.10 lid 1 |
| Rates (tax part) | 8,10% / 37,56% / 49,50% | art. 2.10 lid 1 |
| Column III base amounts | € 3.149 / € 18.001 | art. 2.10 lid 1 |
| Born before 1946: limit, col. III | € 41.123; € 3.330 / € 17.341 | art. 2.10a lid 1 |
| AOW / Anw premium | 17,90% / 0,10% | Regeling premiepercentages 2026 (BWBR0051937) art. I, II |
| Wlz premium | 9,65% | Belastingdienst fisin2026 ch. 27 & §21.9.1 |
| Premie-inkomen cap | € 38.883 (= bracket 1 limit) | art. 8 lid 3 Wfsv (BWBR0017745) |
| AHK | € 3.115, minus 6,398% above € 29.736 | art. 8.10 lid 2 |
| AK a | 8,324%, max € 996 | art. 8.11 lid 2 a |
| AK b | 31,009% above € 11.965, a+b ≤ € 5.300 | art. 8.11 lid 2 b |
| AK c | 1,950% above € 25.845, a+b+c ≤ € 5.685 | art. 8.11 lid 2 c |
| AK d | minus 6,51% above € 45.592 | art. 8.11 lid 2 d |

Cross-checked against the Belastingdienst's own 2026 tables (voorlopige
aanslag 2026, AHK table 2026, premie volksverzekeringen page). All of these
agree: combined first-bracket rate 35,75%, maximum premium € 10.751, the
AHK/AK formulas, and the AOW-age first-bracket rate 17,85%.

## Theorems proved (all closed under the global context)

*Sanity*
- `ib_box1_nonneg`, `premie_nonneg`, `levy_nonneg`: no negative tax.
- `premie_max`: premium ≤ 27,65% × € 38.883 (= € 10.751,15).
- `ib_cont_monotone`, `premie_monotone`: the "intended" bracket tax is monotone.
- `ahk_bounds`, `ak_bounds`, `ahk_antitone`, `ahk_full`, `ahk_zero`,
  `ahk_pos_until`, `ak_zero`, `ak_pos`, `ak_plateau`: credit ranges and
  exact zero points. AHK reaches nil at € 78.423,09, a little before the
  € 78.426 used in the Belastingdienst table. AK reaches nil at € 132.919,19.
- `applied_le_levy`, `applied_le_kort`, `applied_nonneg`, `net_nonneg`,
  `net_le_levy`: art. 8.8 as theorems, so there is no negative income tax.
- `cap_binds_low`, `credits_lost_example`, `net_pos_above`: the cap really
  binds. Below € 11.357,84 the net levy is exactly 0 and part of the credits
  is lost (€ 372,40 at € 10.000).

*Marginal rates* (`Marginal.v`: exact slope of the net levy on each band)

| Band (income) | Marginal rate | Composition |
|---|---|---|
| 0 – 11.357,83 | 0% | credits exceed levy (art. 8.8) |
| 11.357,84 – 11.965 | 27,426% | 35,75 − 8,324 |
| **11.965 – 11.965,40** | **−3,583%** | 35,75 − 8,324 − 31,009 |
| 11.966 – 25.844 | 4,741% | 35,75 − 31,009 |
| 25.845 – 29.736 | 33,80% | 35,75 − 1,95 |
| 29.736 – 38.883 | 40,198% | 35,75 + 6,398 − 1,95 |
| 38.883,01 – 45.588 | 42,008% | 37,56 + 6,398 − 1,95 |
| 45.589 – 45.592 | 43,958% | 37,56 + 6,398 |
| **45.592 – 78.423** | **50,468%** | 37,56 + 6,398 + 6,51 |
| 78.423,09 – 78.426 | 44,07% | 37,56 + 6,51 |
| **78.426,01 – 132.919,18** | **56,01%** | 49,50 + 6,51 |
| ≥ 132.919,19 | 49,50% | top rate |

- `mr_B0` … `mr_B10`, `mr_B1b`: the table above, as exact identities
  `net y2 - net y1 = r * (y2 - y1)`.
- `marginal_exceeds_top_rate`: on [€ 45.592, € 78.423] and
  (€ 78.426, € 132.919] the marginal rate is strictly above the 49,50% top rate.
- `step_bounds` (global): for **every** income y ≥ 0 except the three
  exceptions below, one extra cent raises the net levy by between 0 and
  0,5601 cent. The few-euro slivers between bands are checked exhaustively
  by `vm_compute` through a checker proved sound.
- `max_rate_attained`: 56,01% is reached, so it is the maximum.

## Findings (the "type-check finds something" part)

1. **The combined marginal rate exceeds the top rate.** On € 45.592 to
   € 78.423 (still the 37,56% bracket) it is **50,468%**. On € 78.426 to
   € 132.919 it is **56,01%**, the highest rate anywhere in box 1, because the
   arbeidskorting is still being withdrawn at 6,51% after the 49,50% bracket
   starts. An extra € 1 of wages at € 100.000 costs € 0,5601
   (`extra_euro_at_100k`). This is the well-known phase-out effect, now
   proved with exact bands.
2. **The literal tariff of art. 2.10 is not monotone.** Column III (€ 3.149,
   € 18.001) is the continuous amount rounded *down* to whole euros
   (`colIII_2_is_floor`, `colIII_3_is_floor`; same for art. 2.10a). The
   statutory tax is therefore up to € 0,87 below the continuous formula
   (`ib_box1_vs_cont`), and it drops at the bracket edges:
   - going from € 38.883,00 to € 38.883,01 lowers the net levy by **51,88 cents**;
   - going from € 78.426,00 to € 78.426,01 lowers it by **34,52 cents** (`step_at_b1`, `step_at_b2`);
   - in whole euros, € 38.884 pays 10,29 cents less than € 38.883 (`euro_step_b1`).

   `ib_box1_monotone_off_windows` proves these windows (b1 to b1+€1,39,
   b2 to b2+€0,70) are the only ones in the tariff itself.
   Caveat: this is the statute read literally. How the Belastingdienst's
   software rounds in practice was not verified.
   Cycle 3 (2026-12-08) turned this into a Red case with a proposed fix,
   covering art. 2.10a and box 2 (art. 2.12) too: see
   [`docs/cycles/2026-12-08-tarief-kolom-iii-daling.md`](docs/cycles/2026-12-08-tarief-kolom-iii-daling.md).
3. **A negative marginal rate inside the arbeidskorting.** Clause b starts at
   € 11.965, but clause a only reaches its € 996 cap at € 11.965,40
   (8,324% × 11.965 = € 995,97). For those 40 cents the credit grows at
   39,333%, faster than the 35,75% levy, so the net levy *falls* at
   −3,583% (`mr_B1b`, `step_in_ak_window`). The effect is tiny (1,4 cents in
   total) but real in the statutory text. The Belastingdienst table
   ("€ 996 + 31,009% × (…− € 11.965)") quietly smooths it away, and at
   € 11.965 the statute gives € 995,97 where the table gives € 996
   (`ak_at_11965`).
   Cycle 4 (2026-12-09) turned this into a Red case: it comes from art. 10.7
   lid 2 and lid 8 (the percentage of clause a is derived so that clause a
   reaches € 996 exactly at € 11.965, then rounded *down*), recurs in 2017,
   2020, 2022 and 2025, and has a proposed fix (round that percentage up):
   see
   [`docs/cycles/2026-12-09-arbeidskorting-afronding.md`](docs/cycles/2026-12-09-arbeidskorting-afronding.md).
4. **AOW-age AHK.** By arts. 8.3–8.6 and art. 12 Wfsv, an AOW-age person keeps
   17,85/35,75 of the credit: € 1.555,32 at low income, while the
   Belastingdienst table shows € 1.556 (`ahk_aow_below_published`). The
   phase-out rate 3,195% matches. The Belastingdienst's footnote attributes
   such differences to rounding. For an AOW-age person the top marginal rate
   is 52,75% rather than 56,01% (`aow_step_100k`).

## Simplifications (please read)

- Box 1 only, for one wage earner with no deductions and no partner. Not
  modelled: box 2 and box 3; inkomensafhankelijke combinatiekorting,
  ouderenkorting, alleenstaande-ouderenkorting, jonggehandicaptenkorting (the
  ouderenkorting and jonggehandicaptenkorting only in the cycle-6 files);
  art. 2.10 lid 2 (limiting deductions to 37,56%); partner allocation; the
  minimum guarantee in the second sentence of art. 8.11 lid 2 (a wage-tax
  arbeidskorting floor); partial-year residence or partial premium liability;
  the AOW-age arbeidskorting variant beyond the proportional rule.
- The split of credits into IB and premium parts (art. 8.3–8.6) and their
  cross-offset (art. 9 lid 2 Wfsv) is modelled only through the combined
  totals of art. 8.1 b/d and 8.8. That is exact for the combined amount payable.
- The Wlz rate 9,65% is taken from the Belastingdienst pages (it is set by a
  separate VWS regulation that was not fetched). AOW/Anw come from BWBR0051937.
- Box 3 was left out on purpose. Art. 5.2 in the 1-1-2026 consolidation still
  lists 1,44% / 2,61%. The 2026 deemed returns (provisionally 1,28% / 6,00% /
  2,70%) are fixed by ministerial regulation, and in part only after the year
  ends.
- There are no full end-to-end Belastingdienst examples (assessment amounts)
  to compare with. The cross-checks are the published table formulas, the
  maximum premium and the brackets.

## Slice 2: Bezit en houderschap (BW 3:107–3:125)

Source: the official consolidated XML of Burgerlijk Wetboek Boek 3
(BWBR0005291), version **2025-07-01_0** (retrieved 7 December 2026),
<https://repository.officiele-overheidspublicaties.nl/bwb/BWBR0005291/2025-07-01_0/xml/BWBR0005291_2025-07-01_0.xml>
(same as <https://wetten.overheid.nl/BWBR0005291/2025-07-01>). The XML and a
plain-text extract of art. 3:107–3:125 are in `sources/` (the extract drops the
a./b./c. labels of 3:115; the XML has them).

**The model.** For every good there is one *holding chain* `[h1; …; hn]`:
h1 has the factual power, each holds for the next, and hn holds for himself.
So hn is the bezitter, the others are houders, and possession is onmiddellijk
when n = 1 and middellijk otherwise. Legal facts (inbezitneming, the transfer
forms, tegenspraak, prijsgeven, opvolging…) are events with an exact effect
(`stap`). Each good also carries one bit: is the current possession te goeder
trouw? The legal *title* of a houder is not modelled, only for whom he holds.

**Open texture stays open.** Nothing in the slice decides what the
verkeersopvatting (3:108) or good faith (3:118 lid 1) is. The qualification
of real facts into events is a function argument (`naar_verkeersopvatting`;
`verkeersopvatting_beslist` shows two qualifications of the same ride giving
different results). The good-faith assessment of a new possessor is an input
on the event. What was established or rebutted in court is a `Dossier`
record. The court's assessments in 3:120–3:125 (value of fruits, enrichment
claims, the unfair part of the compensation, "beter recht", force or secrecy)
are inputs too. None of these are axioms; they are section variables, record
fields or function arguments. The presumptions (`Dossier`) and the
consequences (`vergoeding` etc., which take a good-faith `bool`) are not
connected: the court's outcome on 3:118 lid 3 must be fed in by hand.

**Presumptions are presumptions.** 3:109, 3:118 lid 3 and 3:119 are stated
as "established and not rebutted ⇒ taken as established", over a `Dossier`.
They are never stated as facts about the world. Lemmas such as
`vermoeden_bezit_3_109` restate those definitions; the content is in which
facts must be *established* (for 3:119 lid 2 both limbs are positive findings,
`vastgesteld_…`, so an empty dossier never rebuts) and in the soundness
lemmas, which say exactly when a presumption matches reality: only under an
explicit completeness assumption on the dossier. For 3:119 that gives only
`~ ~ rechthebbende` constructively, or `rechthebbende` if rightholdership is
decidable. `fiets_vermoeden_is_geen_waarheid` illustrates a finder favoured
by all three presumptions who is not the owner (the owner is fixed by hand in
the example; Boek 5 is out of scope).

Status: **full** = every condition of the article text is in the statement;
**partial** = some conditions or cases are left out (listed); **input** = the
article's test is not decided, it is an argument; **by construction** = the
lemma holds because the event is defined that way (it documents the model,
it does not test it).

| Article | Content | Status | Main definitions / theorems | File |
|---|---|---|---|---|
| 3:107 | bezit vs houderschap; onmiddellijk/middellijk (lid 1–4) | full, for one chain per good (no medebezit) | `bezit`, `houder`, `onmiddellijk_bezit`, `middellijk_bezit`, `onmiddellijk_houder`, `middellijk_houder`, `bezit_onmiddellijk_of_middellijk`, `houder_onmiddellijk_of_middellijk`, `onmiddellijk_niet_middellijk`, `bezitter_uniek`, `houdt_bezit_of_houder` | `Bezit.v` |
| 3:108 | verkeersopvatting, outward facts | input | `naar_verkeersopvatting`, `Dossier.vastgesteld_houdt` | `Bezit.v`, `Vermoedens.v` |
| 3:109 | holder presumed to hold for himself | full (as presumption) | `vermoed_bezitter`, `vermoeden_bezit_3_109`, `vermoeden_bezit_wijkt_3_109`, `vermoeden_bezit_juist_bij_volledig_dossier` | `Vermoedens.v` |
| 3:110 | acquisition under a legal relationship to hold for another | partial: the principal q is always made bezitter; if q already possesses, only when he holds alone; if q did not hold, the old chain ends (stated) | `VerkrijgingVoor`, `verkrijging_krachtens_rechtsverhouding_3_110`, `verkrijging_voor_bezitter_behoudt_houders_3_110`, `verkrijging_voor_nieuwe_bezitter_3_110` | `Bezit.v` |
| 3:111 | holding for another continues unless an act of the principal or a tegenspraak | partial: no titles; "act of the principal" only via 3:115 b; tegenspraak must be kenbaar and aimed at someone p holds for; own acts of a houder by construction | `houder_wordt_bezitter_alleen_door_titelwijziging_3_111`, `tegenspraak_3_111`, `tegenspraak_niet_kenbaar_3_111`, `tegenspraak_niet_gericht_3_111`, `tegenspraak_zonder_titel_kwade_trouw`, `eigen_handeling_houder_geen_effect`, `houder_eigen_handelingen_geen_effect` | `Bezit.v` |
| 3:112 | possession acquired only by inbezitneming, overdracht, opvolging | full, with 3:110 counted as overdracht/inbezitneming through a holder and tegenspraak as inbezitneming (a reading) | `bezit_slechts_verkregen_door`, `bezit_verloop_verkregen_door` | `Bezit.v` |
| 3:113 | inbezitneming (lid 1); isolated acts insufficient (lid 2) | lid 1 full; lid 2 full given the qualification, which is input | `inbezitneming_3_113`, `terugneming_door_bezitter`, `losse_machtsuitoefening_3_113_lid2` | `Bezit.v` |
| 3:114 | transfer by enabling the acquirer to exercise the power | partial (onmiddellijk bezitter only) | `feitelijke_overdracht_3_114` | `Bezit.v` |
| 3:115 a | constitutum possessorium | full (the beding and tweezijdige verklaring are the event) | `constitutum_possessorium_3_115_a` | `Bezit.v` |
| 3:115 b | traditio brevi manu | full (idem) | `brevi_manu_3_115_b` | `Bezit.v` |
| 3:115 c | transfer to a third-party holder, effective only after acknowledgment/notification | full; one input `erkend` covers both "erkend" and "medegedeeld"; the no-acknowledgment lemma is by construction | `longa_manu_zonder_erkenning_3_115_c`, `longa_manu_3_115_c` | `Bezit.v` |
| 3:115 | zaken only | by construction | `geen_3_115_voor_rechten` | `Bezit.v` |
| 3:116 | successor takes over bezit and houderschap with qualities and defects | full for opvolging into all of o's positions; loops collapse | `opvolging_bezit_3_116`, `opvolging_houderschap_3_116`, `opvolging_erfgenaam_in_keten_3_116`, `opvolging_houder_erft_van_bezitter_3_116`, `opvolging_vermenging` | `Bezit.v` |
| 3:117 | loss by manifest abandonment or by another acquiring (lid 1); continuation (lid 2) | partial: abandonment only for onmiddellijk bezit, so a middellijk bezitter cannot abandon, and a houder losing the good does not end the bezit | `bezitsverlies_3_117` | `Bezit.v` |
| 3:118 | good faith: definition (lid 1), continues (lid 2), presumed (lid 3) | lid 1 input; lid 2 full; lid 3 full (as presumption). That bad faith also persists is a model choice (`trouw_bit_onveranderd_zelfde_bezitter`), not lid 2 | `goede_trouw_3_118`, `goede_trouw_blijft_3_118_lid2`, `goede_trouw_blijft_verloop_3_118_lid2`, `vermoed_goede_trouw`, `vermoeden_goede_trouw_3_118_lid3`, `bewijs_kwade_trouw_3_118_lid3` | `Bezit.v`, `Vermoedens.v` |
| 3:119 | possessor presumed rightholder (lid 1); registergoederen (lid 2) | full (as presumption); lid 2 needs two established facts | `vermoed_rechthebbende`, `weerlegging_3_119`, `vermoeden_recht_3_119`, `vermoeden_recht_wijkt_3_119`, `vermoeden_recht_wijkt_registergoed_3_119_lid2`, `registergoed_lid2_niet_vastgesteld_3_119`, `vermoeden_recht_juist_bij_volledig_dossier` | `Vermoedens.v` |
| 3:120 | fruits for good-faith possessor (lid 1); costs, damages, judicial reduction (lid 2); retention (lid 3); lid 4 extension | arithmetic full, assessments input; the reduction is bounded by the court's "unfair part"; the trigger (claim or return of the good) is not modelled | `af_te_geven_vruchten`, `volle_vergoeding_3_120`, `toegestane_beperking`, `vergoeding`, `beperking_begrensd_3_120_lid2`, `vruchten_dekken_kosten_3_120_lid2`, `opschortingsrecht_3_120_lid3`, `goede_trouw_voor_3_120`, `lid4_als_goede_trouw_3_120` | `BezitGevolgen.v` |
| 3:121 | bad-faith possessor: hand over fruits, costs only via unjust enrichment; applies to the good-faith possessor from invocation (lid 3) | arithmetic full for fruits, costs and third-party damages before/after invocation; liability for the rightholder's damage (lid 1) not modelled | `vergoeding_na`, `na_inroepen_alleen_verrijking_3_121_lid3`, `kwade_trouw_vergoeding_begrensd_3_121_lid2`, `kwade_trouw_geen_schade_derden_3_121`, `goede_trouw_minder_vruchten` | `BezitGevolgen.v` |
| 3:122 | rightholder may transfer the good to the possessor instead | partial: only "compensation not owed"; transfer costs and duty to cooperate not modelled | `verschuldigd_3_122`, `overdracht_bevrijdt_3_122` | `BezitGevolgen.v` |
| 3:123 | right to remove additions, provided the old state is restored | partial (removal only counts with restoration; zaak-only not checked) | `vergoeding_3_123`, `wegnemen_vermindert_vergoeding_3_123`, `wegnemen_zonder_herstel_3_123` | `BezitGevolgen.v` |
| 3:124 | houder sued by a third person | stub (adjustment for the legal relationship is an arbitrary input) | `vergoeding_houder_3_124` | `BezitGevolgen.v` |
| 3:125 | possessory actions within the year; better right unless force/secrecy | lid 1–2: the conditions of this article only (acquired possession, later loss, in time, not dismissed under lid 2), not that the claim is granted; lid 3 (tort) not modelled | `voorwaarden_3_125`, `binnen_het_jaar` (in `Termijnen.v`), `voorwaarden_3_125_vervuld`, `geweld_breekt_beter_recht_3_125_lid2`, `beter_recht_wint_3_125_lid2`, `te_laat_3_125_lid1`, `verlies_voor_verkrijging_3_125_lid1` | `BezitGevolgen.v` |

**Worked examples** (`BezitVoorbeelden.v`, all by computation or by
instantiating the general theorems; several only illustrate what the
definitions say):

- *Found bicycle.* Bram takes Anna's lost bike, so Anna loses possession
  (3:117). All presumptions favour Bram although he is not the owner. Anna's
  receipt rebuts them. Her possessory action is in time on 3 March 2027 and
  too late on 4 March 2027. 29 February: see `termijn_29_februari`.
- *Rented car.* Hanna holds for the Verhuurder (3:110). Her change of mind,
  grabbing the keys and a joyride change nothing (3:111). A kenbare
  tegenspraak aimed at the Verhuurder makes her bezitter, recorded in bad
  faith because she relies on no title; a tegenspraak she keeps to herself,
  or aimed at Willem, changes nothing. The Verhuurder taking the car back
  makes him onmiddellijk bezitter again (`auto_terugneming`). Also covered:
  return of the car, a sale to Willem that only takes effect after Hanna
  acknowledges it (3:115 c), and a sale to Hanna herself (3:115 b).
- *Sale with constitutum possessorium.* Cor sells the painting to Dirk and
  keeps it on his wall. Dirk becomes middellijk bezitter and Cor houder, and
  nothing moves physically (3:115 a).
- *Heirs (3:116).* Erik inherits Bram's bad-faith possession of the bike with
  the defect, and Dirk's good-faith possession of the house in good faith. He
  continues Hanna's lease as houder. When Cor, who borrowed Anna's bike, dies
  with Anna as his heir, houderschap and bezit merge in Anna; when the
  Verhuurder dies with his tenant Hanna as heir, she becomes bezitter.
  Three-link chain Anna → Bram → Cor (painting): if Cor dies with Anna as heir,
  Anna is bezitter; if Bram dies with Anna as heir, Anna holds directly for
  Cor.
- *3:110 when the principal already possesses.* Dirk "fetches" Anna's bike
  that Cor borrowed: nothing changes, Cor still holds it.
- *A right.* The 3:115 forms do nothing for a vordering.
- *Verkeersopvatting.* The same ride is a no-op or an inbezitneming depending
  on the qualification passed in.
- *Fruits and costs.* A house rented out at € 1.000 a month. In good faith
  the possessor keeps € 12.000 of rent and gets € 0 for a € 3.000 roof. In
  bad faith he hands over € 14.000 and gets € 2.500 (the enrichment claim).
  A roof repaired after the owner invoked his right gives even the
  good-faith possessor only the € 2.500. A court asked to cut € 5.000 can cut
  only the € 1.000 it found unfair. 3:120 lid 4 gives the good-faith result
  to someone who knows delivery never happened.
- *Registergoed.* 3:119 lid 2 rebuts the presumption for the house only when
  both facts are established; with only the predecessor's right established
  the presumption stands.

**Interpretive choices (please read).**

- *Tegenspraak* (3:111) makes the houder bezitter if it is kenbaar and
  aimed at someone he holds for; whether a statement is such a tegenspraak is
  for the verkeersopvatting. Its good-faith input is `titel`: whether he
  relies on a title on which he may reasonably consider himself rightholder.
- *Opvolging* (3:116): the heir takes all of o's positions; if he was already
  in the chain, the loop between his and o's places collapses. If the houder
  inherits from the bezitter, his houderschap ends.
- A *houder* who takes power himself (`Inbezitneming` while he holds for
  another) changes nothing. The *bezitter* who takes the good back becomes
  onmiddellijk bezitter. Someone outside the chain who takes power becomes
  onmiddellijk bezitter and everyone in the old chain stops holding. Whether
  a real act is inbezitneming (3:113 lid 1) or an isolated exercise of power
  (lid 2) is, again, the verkeersopvatting's call.
- The good-faith bit is kept as long as the same person stays bezitter
  (that good faith continues is 3:118 lid 2; that bad faith also does is the
  model's choice to assess good faith at acquisition). It is a new input
  whenever someone else becomes bezitter, except on opvolging (3:116), where
  it is inherited.
- 3:119 lid 2 is read as an *additional* ground of rebuttal for
  registergoederen, not as excluding ordinary counter-evidence.
- "Binnen het jaar" (3:125) runs up to and including the same calendar date
  one year later. For 29 February the end date is 28 February (no statutory
  rule found). The weekend extension of the Algemene termijnenwet is not
  applied (its art. 4 sub a excludes terms in years).
- One chain per good: no medebezit. Abandonment and 3:114 are modelled for
  onmiddellijk bezit only.
- Ownership (Boek 5) is slice 3 below; transfer (3:84 ff., 3:86) and
  3:99 are out of scope.

## Slice 3: Eigendom (BW 5:1–5:24)

Source: the official consolidated XML of Boek 5 (BWBR0005288), version
2024-01-01_0, which had no end date when I retrieved it on 7 December 2026,
from
`https://repository.officiele-overheidspublicaties.nl/bwb/BWBR0005288/2024-01-01_0/xml/BWBR0005288_2024-01-01_0.xml`.
A copy is in `sources/`, with a plain-text extract of 5:1–5:31
(`sources/BW5_art1-31_2024-01-01_0.txt`). wetten.overheid.nl blocks
automated fetches; the repository is the same data.

Files:

- `Eigendom.v`: 5:1–5:3 and 5:17. The ownership type is `Niemand`,
  `Alleen p` or `Mede` with value weights.
- `RoerendeZaken.v`: 5:4, 5:18 and 5:19, as steps on the possession state of
  `Bezit.v` plus an ownership map.
- `Vinding.v`: 5:5–5:13.
- `Natrekking.v`: 5:14–5:16 and 5:20.
- `Onroerend.v`: 5:21–5:24.
- `EigendomSamenhang.v`: how this slice fits slice 2 and the 3:105 cycle.
- `EigendomVoorbeelden.v`: worked examples.
- `Termijnen.v` gains `jaar_na`, `maanden_na`, `verstreken`, `dagnummer`
  and `dagen_verlopen`, with the order lemmas.

Status: **full** means the article's rule is modelled in full, given its
inputs. **partial** means part of it is. **input** means the article's
notion is passed in, not computed. **by construction** means the lemma
restates the definition (true by `reflexivity` or close to it).

| Article | Content | Status | Main definitions / theorems | File |
|---|---|---|---|---|
| 5:1 lid 1 | eigendom is the most comprehensive right | not formalised (qualitative) | — | `Eigendom.v` |
| 5:1 lid 2 | use to the exclusion of all, within others' rights and restrictions | partial: sole owners only; both limits are inputs; uniqueness is by construction | `vrij_gebruik_5_1`, `vrij_gebruik_uniek_5_1_lid2`, `gebruik_begrensd_5_1_lid2` | `Eigendom.v` |
| 5:1 lid 3 | owner gets separated fruits, "behoudens rechten van anderen" | partial: the other right is an input or the 3:120 good-faith possessor; a genotsrecht has priority (choice) | `ander_vruchtgerechtigd`, `vruchten_bezitter_te_goeder_trouw_3_120_5_1`, `vruchten_kwade_trouw_eigenaar_5_1_lid3`, `vruchten_aan_eigenaar_5_1_lid3` (by construction) | `Eigendom.v` |
| 5:2 | owner may claim from anyone who holds without right | full for a sole owner; "recht tot houden" is an input; holding is `houdt` from `Bezit.v` (bezitter or houder) | `bevoegd_op_te_eisen_5_2`, `opeisen_ook_van_houder_5_2`, `eigenaar_vindt_wederpartij_5_2`, `geen_opeising_bij_recht_5_2`, `alleen_eigenaar_eist_op_5_2` | `Eigendom.v` |
| 5:3 | owner of a thing owns its bestanddelen unless the law provides otherwise | full given the bestanddeel relation (3:4, input) and "wet anders" (input); fuel-bounded path | `eig_5_3`, `bestanddeel_volgt_5_3`, `bestanddeel_transitief_5_3`, `wet_anders_5_3`, `eig_5_3_stabiel`, `natrekking_via_5_3` | `Eigendom.v` |
| 5:4 | taking possession of an ownerless movable gives ownership | full (inbezitneming from 3:113) | `inbezitneming_5_4`, `occupatie_5_4`, `geen_eigendom_door_inbezitneming_van_andermans_zaak`, `geen_occupatie_onroerend_5_4` | `RoerendeZaken.v` |
| 5:5 | finder's duties a, b, c (lid 1); lid 2–4 | lid 1 full ("met bekwame spoed", "terstond" are inputs); lid 2–4 not modelled | `plicht_a`, `plicht_b`, `plicht_c`, `voldaan_5_5_lid1` | `Vinding.v` |
| 5:6 | finder owner one year after the report (lid 1); non-valuable things (lid 2); mayor after a year (lid 3); owner's report (lid 4) | full, given the inputs (niet-kostbaar, still in power, "redelijkerwijs nog") | `vinder_eigenaar_op`, `vinder_niet_binnen_jaar_5_6_lid1`, `vinder_wordt_eigenaar_5_6_lid1`, `vinder_blijft_eigenaar_5_6`, `rechthebbende_tijdig_5_6_lid4`, `lid2_sluit_lid1_uit_5_6`, `burgemeester_bevoegd_op`, `niet_kostbaar_drie_maanden_5_6_lid2`, `vinder_of_burgemeester_5_6` | `Vinding.v` |
| 5:7 | handing it to the occupant passes the finder's position, no reward | partial: only "no reward" | `beloningsrecht_5_10_lid2`, `geen_beloning_na_afgifte_5_7` | `Vinding.v` |
| 5:8 | mayor's powers: perishables (lid 1–2), animals after two weeks (lid 3), proceeds (lid 4) | lid 3 only (exceptions are an input); lid 1, 2, 4 not modelled | `dier_bevoegd_5_8_lid3`, `dier_twee_weken_5_8_lid3` | `Vinding.v` |
| 5:9 | money: equal amount, lapses when the mayor could sell | partial: only the 5:6 powers count; by construction | `gemeente_schuldig_5_9`, `geldschuld_vervalt_5_9` | `Vinding.v` |
| 5:10 | costs, suspension, deemed abandonment after a month (lid 1); reward (lid 2) | lid 1 full on dates and amounts; lid 2 only who may have the right (the amount is "naar omstandigheden") | `geacht_prijsgegeven_5_10`, `tijdig_betaald_5_10`, `opschorting_5_10`, `opschorting_eindigt_5_10`, `beloning_vereist_plichten_5_10_lid2` | `Vinding.v` |
| 5:11 | new owner must come within a month, else the mayor may dispose | full, with the acquisition dated at the end of the 5:6 year (choice); that the finder became owner is a premise left to the caller | `burgemeester_bevoegd_5_11`, `vinder_tijdig_5_11` | `Vinding.v` |
| 5:12 | delegation to an AMvB | not modelled (the niet-kostbaar list is an input) | — | — |
| 5:13 | treasure: equal shares discoverer / owner of the thing it is found in (lid 1); definition (lid 2); reporting (lid 3) | lid 1 full; lid 2 input; lid 3 not modelled | `schat_5_13`, `is_schat`, `schat_gelijke_delen_5_13_lid1`, `schat_eigen_grond_5_13_lid1`, `schat_geen_derde_5_13` | `Vinding.v` |
| 5:14 | natrekking of movables: hoofdzaak owner (lid 1), co-ownership by value (lid 2), what is hoofdzaak (lid 3) | full for two things; "aanmerkelijk" and the verkeersopvatting are inputs; when they conflict the text gives no answer (`None`); "roerend" is not checked | `hoofdzaak_5_14_lid3`, `natrekking_5_14`, `hoofdzaak_eigenaar_5_14_lid1`, `waarde_bepaalt_hoofdzaak_5_14_lid3`, `mede_eigendom_5_14_lid2`, `strijdige_gronden_5_14_lid3`, `geen_derde_5_14`; and via 5:3 `natrekking_via_5_3` | `Natrekking.v`, `Eigendom.v` |
| 5:15 | vermenging: 5:14 applies by analogy | by construction (same function) | `vermenging_5_15` | `Natrekking.v` |
| 5:16 | zaaksvorming: owner of materials (lid 1); who forms for himself, unless slight costs (lid 2); lid 3 | lid 1–2 full ("kosten rechtvaardigen" and the hoofdmateriaal are inputs); lid 3 not separately modelled | `vorming_5_16`, `vorming_voor_zichzelf_5_16_lid2`, `geringe_kosten_5_16_lid2`, `eigen_materiaal_5_16_lid1` | `Natrekking.v` |
| 5:17 | genotsgerechtigde gets fruits on separation | by construction, as a right of another under 5:1 lid 3 | `vruchten_genotsrecht_5_17` | `Eigendom.v` |
| 5:18 | ownership of a movable lost when the owner abandons possession with that aim | full (abandonment from 3:117; aim is an input) | `prijsgeven_5_18`, `prijsgeven_met_oogmerk_5_18`, `prijsgeven_zonder_oogmerk_5_18`, `prijsgeven_door_niet_eigenaar_5_18`, `prijsgeven_dan_occupatie` | `RoerendeZaken.v` |
| 5:19 | animals: tame (lid 1), others (lid 2) | full; all facts inputs | `dier_eigendom_verloren_5_19`, `tam_dier_niet_verwilderd_5_19_lid1`, `wild_dier_achtervolgd_5_19_lid2`, `dier_verloren_dan_occupatie` | `RoerendeZaken.v` |
| 5:20 | what land ownership covers (lid 1 a–f); networks (lid 2) | by construction (a case table); lid 2 as "wet anders" for 5:3 in the examples | `eigenaar_5_20`, `beplanting_5_20_lid1_f`, `net_5_20_lid2`, `gebouw_van_ander_5_20_lid1_e` | `Natrekking.v` |
| 5:21 | space above and below (lid 1); others if no interest (lid 2); not flying (lid 3) | lid 2–3 by construction, "belang" input; lid 1 not formalised | `ruimtegebruik_ander_toegestaan_5_21`, `vliegen_buiten_5_21_lid3` | `Onroerend.v` |
| 5:22 | entering an open erf | full, inputs for damage/nuisance and the notice; public roads not modelled | `betreden_toegestaan_5_22`, `betreden_open_erf_5_22` | `Onroerend.v` |
| 5:23 | search and removal of a thing or animal (lid 1); damages, retention (lid 2) | by construction | `moet_opsporing_toestaan_5_23`, `opzet_geen_plicht_5_23_lid1`, `retentie_5_23_lid2` | `Onroerend.v` |
| 5:24 | ownerless immovables belong to the State | full | `eigendom_5_24`, `onroerend_nooit_onbeheerd_5_24`, `andere_eigenaar_5_24`, `geen_occupatie_onroerend_5_4_5_24` | `Onroerend.v` |
| 5:25–5:36 | rest of Title 3 (sea bed, beaches, waters, river banks, boundaries) | not modelled | — | — |

**How it fits the other slices** (`EigendomSamenhang.v`):

- `opeising_weerlegt_3_119_5_2` and `vermoeden_blokkeert_opeising_3_119_5_2`:
  in a *coherent* dossier (`samenhangend`: an established ownership of
  someone else counts as counter-evidence against the holder's right), an
  established 5:2 claim and the defendant's 3:119 presumption exclude each
  other. Without coherence both can stand (`dossier_los_beide`), so the
  premise is needed.
- `opeising_juist_5_2`: if the findings are true in the state model, an
  established claim is a real 5:2 claim.
- `verkrijger_3_105_heeft_5_1`: whoever acquires under 3:105 has the 5:1
  lid 2 freedom of use, and nobody else has it. This reads 3:105 for a
  possessed zaak as giving eigendom.
- `eigenaar_klok_onbepaald_huidig`: in the found-clock case of the 3:105
  cycle, the current text leaves the owner under 5:1 undetermined (Tom or
  Vera).
- `eigenaar_bepaald_gewijzigd`: under the proposed amendment the owner is
  determined.
- `klok_tom_geen_revindicatie`: in Vera's outcome, Tom has no 5:2 claim
  against her.

**Worked examples** (`EigendomVoorbeelden.v`):

- *Wallet.*
  - Reported on 4 March 2026: the finder is not owner on 4 March 2027 and is
    owner from 5 March 2027 on (`portemonnee_algemeen`).
  - The owner reports on 4 March 2027: in time, so the finder never
    acquires. On 5 March: too late.
  - Reported on 29 February 2028: owner from 1 March 2029, not on 28
    February.
  - A slow report means no ownership.
  - 5:11: the finder must come for it by 4 April 2027.
  - A cheap umbrella (5:6 lid 2): the mayor may dispose of it from 1 February
    2027 (three months after 31 October 2026).
- *Train.*
  - Without telling the operator (5:5 lid 1 b), the finder gets no ownership
    and no reward.
  - Handing it to the conductor (5:7) also means no reward.
- *Treasure in rented land.*
  - The tenant who finds it shares half and half with the landowner.
  - If the landowner finds it, it is hers alone.
  - If a worker finds it, the worker and the landowner share; the tenant
    gets nothing.
- *Wheel on someone else's car.*
  - The car is the hoofdzaak (8000 against 200), so the car's owner owns the
    wheel. This follows both from 5:14 and from 5:3 (`wiel_5_3`).
  - The wheel's former owner has no 5:2 claim (`wiel_geen_revindicatie`).
- *Wine.*
  - 3000 and 2000 mixed gives co-ownership in that ratio.
  - 5000 against 2000: Cor owns all.
  - If the value test and custom point to different wines: no answer.
- *Sculpture from someone else's marble.*
  - The sculptor who carves for himself owns the statue.
  - If his costs are slight, the marble's owner does.
  - If the marble's owner commissioned it, he owns it.
  - The thief who carves for himself is owner too (`beeld_dief_eigenaar`).
    **5:16 has no good-faith distinction**; the theft matters for liability,
    not for ownership.
- *Tree on the neighbour's land.*
  - Ellen's tree rooted in Frank's field is Frank's (5:3 and 5:20 lid 1 f).
  - The network operator's cable in the same field stays the operator's
    (5:20 lid 2 as "wet anders").
- *Bikes and animals.*
  - A bike put out with the rubbish (5:18) is owned by whoever takes it
    (5:4).
  - A lost bike stays the owner's, who can claim it from the finder (5:2).
  - A stolen bike changes no ownership.
  - A tame parrot that flew off but did not go feral stays Anna's.
  - A deer the owner did not try to recapture belongs to whoever catches it.
- *Ownerless plot.*
  - It belongs to the State.
  - Occupying it changes nothing (5:24 with 5:4).

**Corrections to the scope I was given.** The statute decides; it differs
from the assignment in these points:

- Title 2 (eigendom van roerende zaken) is 5:4–5:19. Title 3 (onroerende
  zaken) is 5:20–5:36, not 5:20–5:31. 5:17 is in Title 2.
- 5:6: the year runs from the *report* (5:5 lid 1 a), not from the find.
  The finder must have met all 5:5 lid 1 duties, and the thing must still be
  in his or the municipality's power.
- 5:13 gives the treasure in *equal shares* to the discoverer and the owner
  of the land or thing. A tenant gets a share only as discoverer.
- 5:14 lid 3 is a value-or-custom test, not a cross-reference to Boek 6.
  5:14–5:16 contain no compensation rule; that is in 6:212 (unjust
  enrichment), not modelled.
- 5:16 does not distinguish good from bad faith. Lid 2 asks only whether the
  person forms the thing "voor zichzelf" and whether the costs justify it.
  Cycle 2 ([write-up](docs/cycles/2026-12-07-specificatie-5-16-kwade-trouw.md))
  shows what that does to 3:86 and proposes an amendment.
- 5:20 lid 1: e is buildings and works, f is plantings. Networks are lid 2.
- 5:1 lid 1 is qualitative and is not formalised.

**Interpretive choices.**

- *Terms.* A term of a year or of months ends at the end of the
  corresponding date. It has expired from the next day. A nonexistent date
  (29 February 2029, 31 April) collapses to the last day of the month. This
  matches `binnen_het_jaar` (3:125). Terms in days count whole days
  (`dagnummer`).
- *5:6 lid 4.* The owner's report is in time if it falls on or before the
  end date. The finder is owner from the day after.
- *5:11.* The acquisition is dated at the end of the 5:6 year.
- *5:1 lid 3.* A genotsrecht has priority over a good-faith possessor for
  the fruits.
- *5:14 lid 3.* "of" means either ground suffices. A conflict between the
  two grounds has no answer (`Strijdig`, `None`).
- *5:3 and 5:14 together.* 5:3 is modelled as derived ownership along the
  bestanddeel relation. 5:14 lid 1 then follows (`natrekking_via_5_3`).
- *5:16 lid 1, several owners.* An input index of the hoofdmateriaal is
  used; otherwise the result is co-ownership by value.
- *3:105.* For a possessed zaak, 3:105 gives eigendom (possession "voor
  zichzelf" is possession as owner).
- *Single owners only.* 5:1 lid 2 and 5:2 are modelled for single owners
  only; co-ownership (3:166 ff.) is not.

## Red-green-refactor cycles

Each cycle is one PR with three commits and a write-up in
[`docs/cycles/`](docs/cycles/README.md):

1. **Red**: read the statute, find one real defect (a step that fails, a
   provision that never triggers, or two articles that contradict or decide
   each other) and pin it down with a counterexample (QEX) under a faithful
   encoding of the current text.
2. **Green**: the smallest amended rule that resolves it, proved to handle the
   QEX and to agree with the current text where that text is not defective;
   worded as a suggested wetswijziging and linted against the official XML
   (`make lint`: every cited article/lid exists, every anchor is verbatim).
3. **Refactor**: improve the code without changing any existing statement
   (`make statements` prints every statement; `make statements-diff
   BASE=<ref>` builds `<ref>` in a temporary worktree and fails if any of
   its statements changed or disappeared).

| Date | Defect | Files |
|---|---|---|
| 2026-12-07 | 3:105 lid 2 and 3:125 lid 2 decide each other: a lost good found by someone else just before acquisitive prescription completes has two self-consistent owners | `Verjaring105.v`, `Verjaring105Wijziging.v`, `Termijnen.v` |
| 2026-12-07 (2) | 5:16 lid 2 lets a thief's own labour switch off the good-faith test (3:86 lid 1) and the theft protection (3:86 lid 3): a knowing buyer of a statue carved from stolen marble is safe, a knowing buyer of the marble is not. Proposed: no 5:16 lid 2 acquisition for a maker who knew or ought to know the material was stolen. The book-scanning angle (Auteurswet 15o) was examined and is out of scope: scans are not zaken (3:2) | `Specificatie516.v`, `Specificatie516Wijziging.v`, `Beslis.v` |
| 2026-12-08 | Column III of art. 2.10 / 2.10a / 2.12 Wet IB 2001 is the previous row's top rounded down to whole euros (since the 2001 original), so the tax drops at each boundary: € 38.884 owes 14,74 cent less box-1 tax than € 38.883 (also net of premium and credits), a pre-1946 taxpayer with € 41.124 owes 58,74 cent less than with € 41.123, box 2 € 68.844 owes 22,5 cent less than € 68.843. Proposed: "doch ten minste het bedrag dat de voorgaande regel van de tabel oplevert bij een [...] inkomen [...] gelijk aan het in kolom I vermelde bedrag" (same in art. 20a/20b Wet LB 1964); equal to current law outside windows of at most € 2,56; linted against the BWB XML | `TariefKolomIII.v`, `TariefKolomIIIWijziging.v`, `Tarief.v` |
| 2026-12-09 | Art. 8.11 lid 2 onderdelen a and b with art. 10.7 lid 2 and lid 8 Wet IB 2001 (and, via art. 22d, art. 22a Wet LB 1964): the percentage of onderdeel a is derived so that its € 996 maximum is reached exactly at the € 11.965 where onderdeel b starts (996 / 11.965 = 8,32428%) but then rounded arithmetically to 8,324%, so for 40 cent above € 11.965 the credit outgrows the levy and one cent more income gives less net tax (€ 11.965,21 owes less than € 11.965,20); the same happens in 2017 (2,5 euro), 2020, 2022, 2025. Proposed: art. 10.7 lid 8 rounds the lid 2 percentage up (8,325% in 2026); equal to current law from € 11.965,41, at most 11,97 cent difference below, net amount monotone up to € 38.883; linted against the BWB XML | `ArbeidskortingVenster.v`, `ArbeidskortingWijziging.v`, `Kortingen.v` (parametrised `ak_met`) |
| 2026-12-10 | Art. 8.14a lid 1 onderdeel c with lid 3 Wet IB 2001: onderdeel c needs a strictly lower arbeidsinkomen than the partner, lid 3 gives the combinatiekorting "alleen voor de oudste" when the incomes are equal, but then neither partner passes onderdeel c, so lid 3 can never trigger and a couple with equal arbeidsinkomen gets nothing (€ 3.032 at € 40.000; one cent more for the partner gives it in full). Present since art. 8.14a was inserted (Stb. 2003, 526). Proposed: "een arbeidsinkomen heeft dat niet hoger is dan dat van zijn partner"; equal to current law except for equal incomes; same-age partners with equal income remain unresolved; linted against the BWB XML | `CombinatiekortingGelijk.v`, `CombinatiekortingGelijkWijziging.v` |
| 2026-12-11 | Art. 8.16a lid 1 with art. 8.17 lid 1 and 2 Wet IB 2001: the jonggehandicaptenkorting does not apply "tenzij voor hem de ouderenkorting geldt"; the ouderenkorting "geldt" by age alone (lid 1) while its amount falls to nihil (lid 2). A Wajong beneficiary in the year of reaching the AOW age loses the € 923 for a smaller ouderenkorting from € 53.628,67 and for nothing from € 59.782 (€ 60.000: nihil, against € 923 the year before). Arose when Stb. 2011, 288 moved the income test from 8.17 lid 1 to lid 2 (in werking 2013-01-01). Proposed: delete the "tenzij" in lid 1, and let lid 2 reduce the jonggehandicaptenkorting by the ouderenkorting, not below nihil (the larger of the two; equal to current law up to € 53.628,66); the loonheffing (Wet LB 22aa, 22b) is unaddressed; linted against the BWB XML | `JonggehandicaptenOuderenkorting.v`, `JonggehandicaptenOuderenkortingWijziging.v` |
| 2026-12-12 | Art. 1.2 lid 5 with lid 1 Wet IB 2001: unmarried partners stay partners after admission to a care home only after "de in dat onderdeel bedoelde inschrijving" ends, but the inschrijving at the same address is in the aanhef of lid 1 and no onderdeel mentions the partners' inschrijving (onderdeel e: a child's): as written the extension never applies. Added by Stb. 2010, 873 (in werking 2011-01-01). Proposed: "in dat onderdeel" becomes "in dat lid" (two words); linted against the BWB XML | `PartnerOpname.v`, `PartnerOpnameWijziging.v` |
| 2026-12-13 | Art. 1.2 lid 3 Wet IB 2001: a person has at most one partner, and when lid 1 gives several the 5a AWR partner decides, else "degene die op grond van de in het eerste lid eerstgenoemde categorie" (onderdeel a); with nobody in a the rule names no one (loosely read three outcomes, strictly read none) and with two in a it names two, against "slechts één partner". Words from Stb. 2009, 611 (Fiscale vereenvoudigingswet 2010; in werking 2011-01-01). Proposed: first onderdeel that holds, then the oldest, then the inspecteur designates; linted against the BWB XML | `PartnerRangorde.v`, `PartnerRangordeWijziging.v` |
| 2026-12-14 | Art. 22a lid 2 onderdeel c Wet LB 1964: the third step of the arbeidskorting is measured on "het arbeidsinkomen", undefined in the Wet LB, while onderdelen a, b and d use "dat loon" (b, d: "bij een tijdvakloon op jaarbasis"); annual loon, loon of the tijdvak or IB arbeidsinkomen give € 5.576,02 / € 5.300 / € 5.685 for € 40.000 loon (up to € 385 apart). Words from Stb. 2019, 510 art. XX (Belastingplan 2020; in werking 2020-01-01), copied from the Wet IB insertion. Proposed: "van dat loon voorzover dit bij een tijdvakloon op jaarbasis meer bedraagt dan" for "van het arbeidsinkomen voor zover dat meer bedraagt dan"; linted against the BWB XML | `LoonbelastingArbeidskorting.v`, `LoonbelastingArbeidskortingWijziging.v` |
| 2026-12-15 | Art. 10.10 lid 1 Wet IB 2001 (vaste inrichting in Aruba, Curaçao, Sint Maarten or the BES): the investeringsaftrek applies "in afwijking van artikel 3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a, onder 2°", so from the whole of lid 1 onderdeel a, the bosbedrijf exclusion (onder 1°) included, where 2002-2011 deviated from the double-taxation exclusion (onder 2°) only: a € 50.000 forestry tractor on Bonaire whose voordelen are outside the winst gets € 14.000 KIA, in the Netherlands nothing. "onder 2°" was lost by the non-matching wijzigingsopdracht of Stb. 2011, 562 art. I CC (Fiscale verzamelwet 2011, a renumbering per the MvT) and the wording enacted by Stb. 2013, 565 art. I Ka (Belastingplan 2014; in werking 2014-01-01). Also "artikel 3.51, eerste lid" cites a lid that has not existed since 2004. Proposed: "onderdeel a, onder 2°, en vierde lid, onderdeel a, onder 2°" and "artikel 3.51,"; equal to current law outside the Caribbean bosbedrijf case; linted against the BWB XML (lint now also checks cited onderdelen) | `InvesteringsaftrekCaribisch.v`, `InvesteringsaftrekCaribischWijziging.v` |
| 2026-12-16 | Art. 3.47 lid 3 Wet IB 2001 (desinvesteringsbijtelling): onderdeel c treats a change of destination into the double-taxation exclusion of art. 3.45 lid 1 onderdeel a onder 2° as a vervreemding, nothing treats the bosbedrijf exclusion of the same onderdeel (onder 1°) so: a € 50.000 tractor bought for akkerbouw (KIA € 14.000) and moved into the exempt bosbedrijf of the same enterprise keeps the aftrek, moved to a German vaste inrichting it gives € 11.200 bijtelling, bought for the bosbedrijf it gets nothing; likewise when a verzoek under art. 3.11 lid 2 ends. In the original text (Stb. 2000, 215), relettered by Stb. 2013, 565 art. I E (Belastingplan 2014). Proposed: a new onderdeel d, "het gaan voldoen van een goed aan de omschrijving van artikel 3.45, eerste lid, onderdeel a, onder 1°, doordat de bestemming van het goed wordt gewijzigd of doordat artikel 3.11, eerste lid, weer op de belastingplichtige van toepassing wordt"; equal to current law for every event by which the asset does not come under onder 1°; linted against the BWB XML (lint now also checks that an inserted onderdeel is free) | `DesinvesteringBosbedrijf.v` (lid 3 as a list of onderdelen), `DesinvesteringBosbedrijfWijziging.v` |
| 2026-12-17 | Art. 3.47 lid 3 onderdeel b and lid 1 Wet IB 2001 (desinvesteringsbijtelling): onderdeel b joins the KIA exclusion of art. 3.45 lid 2 a (leased to third parties) and the EIA/MIA exclusion of lid 4 a (leased to non-residents) with "en", and lid 1 claws back one percentage, the sum of all kinds (art. 3.40). A € 50.000 heat pump with KIA € 14.000 and EIA € 20.000, leased to a Dutch company (value € 40.000): disjunctively € 27.200 back (EIA included, though lid 4 a does not apply), conjunctively € 0 (KIA kept, though lid 2 a applies); every reading gives € 0 or € 27.200, never the KIA part € 11.200. Structure in the original text (Stb. 2000, 215), current wording Stb. 2013, 565 art. I E 1 (Belastingplan 2014). Proposed: «tweede lid, onderdeel a, of vierde lid, onderdeel a, met dien verstande dat ter zake van deze gelijkstelling voor de toepassing van het eerste lid als investeringsaftrek uitsluitend in aanmerking wordt genomen de kleinschaligheidsinvesteringsaftrek indien het goed gaat voldoen aan de omschrijving van artikel 3.45, tweede lid, onderdeel a, en de energie-investeringsaftrek en de milieu-investeringsaftrek indien [...] vierde lid, onderdeel a» for «tweede lid, onderdeel a, en vierde lid, onderdeel a»; Femke € 11.200, unchanged outside onderdeel b and where both exclusions apply; linted against the BWB XML | `DesinvesteringPerAftrek.v`, `DesinvesteringPerAftrekWijziging.v` (lid 1 as lemmas: all or nothing, monotone) |
| 2026-12-18 | Art. 3.78a lid 1 and lid 4 Wet IB 2001 (startersaftrek bij arbeidsongeschiktheid): lid 1 lets the deduction gelden for a disabled starter who was not an entrepreneur in one of the five preceding years, with no cap on prior use, while lid 4 states an amount only for 0, 1 or 2 prior years (€ 12 000, € 8000, € 4000, each capped at the profit). Sanne, 2026, not an entrepreneur in 2022, the deduction applied in 2023, 2024 and 2025, 900 hours, a WIA benefit, under the AOW age, profit € 20.000: lid 1 holds and lid 4 has no amount, so the ondernemersaftrek (art. 3.74) and the MKB-winstvrijstelling (art. 3.79a) have none either. The two sister starter provisions cap their increase at twice (art. 3.76 lid 3, art. 3.77 lid 2). In the inserted text (Stb. 2006, 682, Belastingplan 2007); Stb. 2014, 270 only renames the Wajong act. Proposed: «bij het begin van het kalenderjaar de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, nog niet heeft bereikt, en bij wie in de vijf voorafgaande kalenderjaren niet meer dan tweemaal deze aftrek is toegepast» for the age clause; Sanne € 0, lid 4 total wherever the amended lid 1 holds, identical at two or fewer prior years and wherever lid 1 already fails; linted against the BWB XML | `StartersaftrekArbeidsongeschiktheid.v`, `StartersaftrekArbeidsongeschiktheidWijziging.v` (prior-use cap as a parameter of lid 1) |
| 2026-12-19 | Art. 10.1 lid 1 Wet IB 2001 indexes the amounts mentioned in, among others, "6.17, vierde lid", but art. 6.17 lid 4 contains no euro amount: it joins the gezinshulp expenses and the verzamelinkomen of full-year partners. The three thresholds of the extra-gezinshulp table stand in lid 3 (€ 39.701 / € 59.549 / € 79.387 in 2026). A single taxpayer with verzamelinkomen € 39.500 and € 1.000 documented gezinshulp gets € 605 on the un-replaced 2025 table and € 1.000 on the 2026 table. Stb. 2024, 434 art. I onderdeel S replaced "derde lid" with "vierde lid" on 1 January 2025; onderdeel M of the same Act did not renumber lid 3. Proposed: «6.17, vierde lid» becomes «6.17, derde lid»; linted against the BWB XML | `InflatiecorrectieGezinshulp.v`, `InflatiecorrectieGezinshulpWijziging.v` (the cited lid as a parameter of art. 10.1) |
| 2026-12-20 | Art. 6.20 lid 1 Wet IB 2001: onderdeel a sets a flat zorgkostendrempel of € 166 when verzamelinkomen ≤ € 9.680, onderdeel b 1,65% of verzamelinkomen above that, but 1,65% × € 9.680 = € 159,72 < € 166, so at € 9.681 the drempel falls to € 159,7365 and, with € 500 zorgkosten, one euro more income lowers belastbaar inkomen and Box 1 tax; partners: € 332 at € 19.360 against € 319,4565 at € 19.361. The cliff opened with Stcrt. 2009, 20620 and is still open in 2026. Proposed: onderdeel a becomes «1,65% van € 9.680», and lid 2 drops the separate replacement of € 166 by € 332; equal to current law above the first threshold; linted against the BWB XML | `Zorgkostendrempel.v`, `ZorgkostendrempelWijziging.v` (the drempel as a schema) |
| 2026-12-21 | Art. 10.6b lid 3 Wet IB 2001 cites "artikel 8,10, tweede lid" for the income threshold of the algemene heffingskorting, while lid 1 and lid 2 cite "artikel 8.10". "8,10" is not an article number of the Act, so the 108% rule does not set the € 29.736 of art. 8.10 lid 2. 108% × 12 × € 2.294,40 = € 29.735,424. The comma was introduced by Stb. 2024, 434 art. I onderdeel U (Belastingplan 2025). Proposed: «artikel 8,10, tweede lid» becomes «artikel 8.10, tweede lid»; linted against the BWB XML | `AhkDrempelVerwijzing.v`, `AhkDrempelVerwijzingWijziging.v` (the threshold as a schema of the cited token) |
| 2026-12-22 | Art. 3.78 lid 1 and lid 2 Wet IB 2001 (meewerkaftrek): lid 1 lets the deduction gelden for an entrepreneur who meets the urencriterium and whose partner performs unpaid labour in the enterprise, with no hours test, while lid 2's table states an amount only from 525 hours (1,25%, 2%, 3%, 4% of the winst). Noor, 2026, 1300 hours, partner 400 unpaid hours, winst € 40.000: lid 1 holds and lid 2 has no amount, so the ondernemersaftrek (art. 3.74) and the MKB-winstvrijstelling (art. 3.79a) have none either. At 525 hours the first row gives € 500. In the original text (Stb. 2000, 215, in werking 2001-01-01); the WTI records no later version. Proposed: «van wie de partner in het kalenderjaar ten minste 525 uren zonder enige vergoeding arbeid verricht» for «van wie de partner zonder enige vergoeding arbeid verricht»; Noor € 0, lid 2 total wherever the amended lid 1 holds, identical from 525 hours and wherever lid 1 already fails; linted against the BWB XML | `Meewerkaftrek.v`, `MeewerkaftrekWijziging.v` (the 525-hour test as a parameter of lid 1) |
| 2026-12-23 | Art. 3.76 lid 4 with lid 2 Wet IB 2001 (zelfstandigenaftrek at AOW age): lid 4 sets the deduction at 50% of "het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid", but lid 2 gives its € 1.200 only to an entrepreneur who has not reached the AOW age, so for every case of lid 4 lid 2 states no amount. Gerrit, 2026, AOW age, 1300 hours, winst € 30.000: strictly no amount, widely € 600. Lid 4 and the condition date from Stb. 2006, 682 (in werking 2007-01-01, per BWB bron). Proposed: «het in het tweede lid vermelde bedrag, vermeerderd met de verhoging, bedoeld in het derde lid» for «het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid»; Gerrit € 600, total, unchanged below the AOW age, equal to the wide reading; linted against the BWB XML | `ZelfstandigenaftrekAow.v`, `ZelfstandigenaftrekAowWijziging.v` |
| 2026-12-24 | Art. 10bis.1 lid 4 with art. 10bis.2 lid 6 Wet IB 2001 (bankspaar, set-off under art. 3:265d Wft): lid 4 treats a new debt as incurred for an eigen woning only if a replacement spaarrekening eigen woning "als bedoeld in artikel 10bis.2, zesde lid" is opened, and lid 6 treats the replacement account as a continuation only "mits" a debt "als bedoeld in artikel 10bis.1, vierde lid" is incurred, so each condition is the other's result. Noor restores debt and account in time: both (apply, apply) and (neither applies) are consistent. Both lids from Stb. 2013, 583 (in werking 2014-01-01). Proposed: in lid 4, second sentence, "als bedoeld in artikel 10bis.2, zesde lid" vervalt; Noor: both apply, one outcome in every case, unchanged where a factual condition fails; linted against the BWB XML | `BankspaarVerrekening.v`, `BankspaarVerrekeningWijziging.v` |
| 2026-12-25 | Art. 3.41 lid 2 Wet IB 2001 (kleinschaligheidsinvesteringsaftrek): the phase-out row, € 20.072 minus 7,56% of the part of the investeringsbedrag above € 132.746, still gives € 0,956 at its end, € 398.236, while the next row gives € 0 for more than € 398.236. Hanna, € 398.236: € 0,956; € 398.237: € 0. The deduction stays below € 0,956 up to about € 398.248,65. The structure dates from Stb. 2009, 609 (in werking 2010-01-01, residual then € 0); the drop opened with the first indexation, Stcrt. 2010, 20600 (in werking 2011-01-01); the 2026 figures come from Stcrt. 2025, 40487. Proposed: the last row "€ 398.236 – € 0" becomes the phase-out formula, "doch niet verder dan tot nihil"; Hanna at € 398.237 gets € 0,8804, equal to current law up to € 398.236, € 0 once the formula is negative; linted against the BWB XML | `KiaAfbouw.v`, `KiaAfbouwWijziging.v` |
| 2026-12-26 | Art. 3.127 lid 6 Wet IB 2001 delegates AMvB rules for "de in het vierde lid, bedoelde waardeaangroei van pensioenaanspraken", but lid 4 sets the vermindering at the premiums and names no aangroei. Sanne: lid 4 gives € 4.000, lid 6 has no object in lid 4. Proposed: "waardeaangroei van pensioenaanspraken" becomes "vermindering in verband met de opbouw van pensioenaanspraken"; linted against the BWB XML | `LijfrenteWaardeaangroei.v`, `LijfrenteWaardeaangroeiWijziging.v` |
| 2026-12-27 | Art. 3.42a lid 5 Wet IB 2001 lets lid 4 count milieu-advies costs only for an SME "als bedoeld in bijlage I van Verordening EG nr. 70/2001", but that regulation is not in force (applies until 30 June 2008). Noor, SME, investering € 50.000, advies € 2.000: strictly the grondslag stays € 50.000, widely € 52.000. Citation from Stb. 2001, 642 (in werking 25 September 2002). Proposed: "bijlage I van Verordening EG nr. 70/2001" becomes "bijlage I van Verordening (EU) nr. 651/2014"; Noor € 52.000, equal to the wide reading; linted against the BWB XML | `MiaAdviesMkb.v`, `MiaAdviesMkbWijziging.v` |
| 2026-12-28 | Art. 7.8 lid 6 Wet IB 2001 ends its last sentence with "aan de inhoud en de vormgeving van de inkomensverklaring", words of the old AMvB delegation that Stb. 2025, 431 art. I onderdeel N (Fiscale verzamelwet 2026, in werking 2026-01-01) neither replaced nor deleted. Lena, Belgian resident, statement requested but not signed, other proof offered: if the leftover words are ignored she can qualify, if they are attached to "is voldaan" she does not. Proposed: those words lapse, so the sentence ends at "is voldaan", as the amending act wrote it; linted against the BWB XML | `InkomensverklaringRestant.v`, `InkomensverklaringRestantWijziging.v` |
| 2026-12-29 | Art. 6.39a lid 3 with art. 6.39 lid 1, 2 and 4 Wet IB 2001 (culturele giften): lid 3 raises the maximum of "artikel 6.39, eerste en tweede lid"; since Stb. 2023, 498 (in werking 2024-01-01) the partner rule is lid 4 and lid 2 is the evidence rule for gifts in kind. Anna and Bram: paired reading € 6.000, shared reading € 6.650. Proposed: cite "artikel 6.39, eerste en vierde lid". | `CultureleGiftenVerwijzing.v`, `CultureleGiftenVerwijzingWijziging.v` |
| 2026-12-30 | Art. 3.87 lid 5 Wet IB 2001 (reisaftrek): for one to three travel days a week the deduction is a fraction of the table up to 90 km and switches above 90 km to € 0,29 per km times the travel days. Eva, three days a week, 138 days: € 1.986,75 at 90 km, € 2.649 at 91 km. Wording from Stb. 2000, 215 (in werking 1 January 2001). Proposed: above 90 km start from the amount at 90 km and add only for the additional kilometers; Eva € 2.026,77 at 91 km; linted against the BWB XML | `ReisaftrekGrens.v`, `ReisaftrekGrensWijziging.v` |
| 2026-12-31 | Art. 3.22 lid 4 and art. 3.23 lid 1 Wet IB 2001 (tonnage regime): four references cite ships "als bedoeld in artikel 1, tweede lid, van de Schepenwet". Stb. 2026, 39 (in werking 1 July 2026) removed that lid and moved the definition of schip to lid 1. Dirk tows a floating dock across the North Sea: the literal references give no answer. Proposed: cite "artikel 1, eerste lid, van de Schepenwet"; linted against the BWB XML | `SchepenwetVerwijzing.v`, `SchepenwetVerwijzingWijziging.v` |
| 2027-01-01 | Art. 3.16 lid 13 with lid 1 onderdelen a and b Wet IB 2001 (werkruimte in a rented dwelling whose rental right belongs to the business assets): lid 13 excepts a separate workspace if the taxpayer meets onderdelen a and b of lid 1, which exclude each other. Sanne, € 3.000 rent for a separate workspace: literal lid 13 allows no deduction. Wording from Stb. 2016, 544 (in werking 1 January 2017). Proposed: "onderdeel a of onderdeel b"; Sanne deducts € 3.000; linted against the BWB XML of 2027 | `WerkruimteHuurrecht.v`, `WerkruimteHuurrechtWijziging.v` |
| 2027-01-02 | Art. 3.54a lid 3 with lid 2 Wet IB 2001 (terugkeerreserve): lid 3 writes the factor as "(100-L/100) deel", 99,81 at the 19% corporate tax rate of 2027, where the explanatory memorandum describes 100% minus that rate. Marieke, transfer gain € 120.000 and corporate profit € 100.000: literal reserve −€ 4.930.500 instead of +€ 19.500. Wording from Stb. 2018, 505 (in werking 1 January 2019). Proposed: "((100-L)/100) deel"; linted against the BWB XML of 2027 | `TerugkeerreserveFormule.v`, `TerugkeerreserveFormuleWijziging.v` |

## Reproduction

Requires **Rocq 9.2** (developed with The Rocq Prover 9.2, OCaml 5.3.0; any
Rocq 9.x with the bundled Stdlib should work). No other libraries are needed.

```sh
# e.g. via opam:  opam install rocq-prover.9.2.0
# or via docker: docker run --rm -v "$PWD":/w -w /w rocq/rocq-prover:9.2 make
make                # generates Makefile.rocq from _CoqProject and builds theories/
make check-admits   # fails on Admitted/admit/give_up/Axiom(s)/Parameter(s)/Conjecture(s)/Hypothesis
make audit          # scripts/audit.sh: Print Assumptions on everything
make statements     # scripts/statements.sh: print every statement (diff it across a refactor)
make lint           # needs python3: lint proposed amendments against the BWB XML (docs/cycles/lint.tsv)
make quotes DOC=docs/cycles/<write-up>.md   # needs python3: statute quotes of a write-up verbatim in the BWB XML
```

`make audit` runs `scripts/audit.sh`. It first checks that every
`theories/*.v` is listed in `_CoqProject` (a file outside it would be neither
built nor audited), that every write-up in `docs/cycles/` is linked from
its index, and that no two modules declare the same name
(`scripts/unique-names.sh`, grandfathered names in
`scripts/unique-names.allow`; a shadowed name makes statements-diff report
false changes). Then it checks two lists and fails on any
`Axioms:` output or if the number of `Closed under the global context` lines
differs from the number of `Print Assumptions` lines (no fixed threshold):

1. the headline list `theories/Assumptions.v` (539 theorems, 22 of them from
   cycle 3, 28 from cycle 4, 22 from cycle 6, 18 from cycle 7, 18 from cycle 8,
   18 from cycle 9, 21 from cycle 10, 23 from cycle 11, 28 from cycle 12,
   30 from cycle 13, 28 from cycle 14, 21 from cycle 15, 20 from cycle 16,
   30 from cycle 17, 12 from cycle 18);
2. every `Theorem`, `Lemma` and `Example` in the project, collected
   automatically (currently 885; the
   possession slice has 164 of them, the ownership slice 116, cycles 1 and 2
   18 each, cycle 3 36 including `Tarief.v`, cycle 4 28, cycle 6 22, cycle 7 20, cycle 8 21, cycle 9 18, cycle 10 21, cycle 11 26, cycle 12 25, cycle 13 30, cycle 14 39, cycle 15 67, cycle 16 35, cycle 17 30, cycle 18 17, the `Beslis` helper 3).

A clean build takes about 25 s. CI (`.github/workflows/build.yml`) runs the
same steps in the `rocq/rocq-prover:9.2` container.

## Sources

`sources/` contains unmodified copies of the official consolidated XML of the
Wet inkomstenbelasting 2001 (BWBR0011353, version 2026-01-01_1) and the Wet
financiering sociale verzekeringen (BWBR0017745, version 2026-01-01_0), of
Burgerlijk Wetboek Boek 3 and Boek 5 (see the slices), of the Wet op de
loonbelasting 1964 (BWBR0002471, version 2026-10-08_0; used only for the
cycle-3 and cycle-4 amendment lints and the cycle-6 quotes of art. 22aa and 22b), of the cycle-7 extract `IB2001_art1.2_lid5_partner_2011-2026.txt` (art. 1.2 lid 1 and 5, 2011 and 2026, with the Staatsblad 2010, 873 text), of the cycle-8 extract `IB2001_art1.2_lid3_een_partner_2011-2026.txt` (art. 1.2 lid 3, its history and the Stb. 2009, 611 text), of the cycle-10 extract `IB2001_art10.10_lid1_3.45_3.51_2002-2026.txt` (art. 10.10 lid 1 in every changed version 2002-2026, art. 3.45, 3.51, 3.11, 3.40, 3.41, 3.47, and the Stb. 2003, 526, 2011, 562 and 2013, 565 texts with the MvT Kamerstukken II 32 810, nr. 3), of the cycle-11 extract `IB2001_art3.47_lid3_3.45_3.11_2001-2026.txt` (art. 3.47, 3.45, 3.43 and 3.11 in force, art. 3.47 lid 3 onderdeel c in every wording 2001-2026, with the Stb. 2000, 215 and 2013, 565 texts), of the cycle-13 extract `IB2001_art3.78a_startersaftrek_arbeidsongeschiktheid_2007-2026.txt` (art. 3.78a, the caps in art. 3.76 lid 3 and art. 3.77 lid 2, and Stb. 2006, 682, 2009, 580, 2012, 669 and 2014, 270), of the cycle-14 extract `IB2001_art10.1_6.17_inflatiecorrectie_2009-2026.txt` (art. 10.1 lid 1 and art. 6.17, the year table 2009-2026, and Stb. 2024, 434, Stcrt. 2024, 38492, Stcrt. 2025, 40487 and Stb. 2026, 376), of the cycle-15 extract `IB2001_art6.20_zorgkostendrempel_2009-2026.txt` (art. 6.20, the year table 2009-2026, and Stb. 2008, 606, Stcrt. 2009, 20620 and Stcrt. 2025, 40487), of the cycle-16 extract `IB2001_art10.6b_8.10_ahk_drempel_2024-2026.txt` (art. 10.6b and art. 8.10, the 2024 text, Stb. 2024, 434 art. I onderdelen S and U, and the 1 January 2026 minimum monthly wage), of the cycle-17 extract `IB2001_art3.78_meewerkaftrek_2001-2026.txt` (art. 3.78, art. 3.6, 3.74 and 3.79a, and Stb. 2000, 215) of the cycle-21 extract `IB2001_art3.127_lid6_waardeaangroei_2022-2026.txt` (art. 3.127 in the consolidations 2022-2026, art. 10a.25, and excerpts of Stb. 2023, 216, Stb. 2023, 218, Stcrt. 2023, 34571 and Stb. 2025, 431), of the cycle-22 extract `IB2001_art3.42a_lid5_mkb_2002-2026.txt` (art. 3.42a lid 5 in the consolidations 2002-2026, Stb. 2001, 642 and Stb. 2002, 477, and the EUR-Lex status of Regulations 70/2001, 800/2008 and 651/2014), of the cycle-20 extract `IB2001_art3.41_kia_afbouw_2010-2026.txt` (art. 3.41 in 2010, 2011 and 2026, art. 10.1 lid 1, Stb. 2009, 609, Stcrt. 2010, 20600 and Stcrt. 2025, 40487, and the phase-out residual for every version 2010-2026), and of the Algemene wet inzake rijksbelastingen (BWBR0002320, version 2026-10-01_0; used only for the cycle-8 quote of art. 5a lid 5), and of the Auteurswet
(BWBR0001886, version 2026-01-01_0; used only to check the article numbers and
quotes in the cycle-2 write-up, no Auteurswet article is modelled), and of the Wet inkomstenbelasting 2001
(BWBR0011353, version 2027-01-01_0; used for cycle 27 with the extract
`IB2001_art3.16_lid13_werkruimte_2005-2027.txt`), of the Wet op de vennootschapsbelasting 1969
(BWBR0002672, version 2027-01-01_0; used for cycle 28 with the extract
`IB2001_art3.54a_lid3_terugkeerreserve_2002-2027.txt`), from
the Dutch government's public repository
<https://repository.officiele-overheidspublicaties.nl/bwb/>. Under art. 11 of
the Dutch Auteurswet (Copyright Act), statutes are not subject to copyright.

## License

Copyright (c) 2026 Jeroen Bloemscheer.

Licensed under the **European Union Public Licence v. 1.2 (EUPL-1.2)**; see
[`LICENSE`](LICENSE) (official English text, SPDX identifier `EUPL-1.2`).
The statute texts in `sources/` are public-domain government publications and
are not covered by this licence.

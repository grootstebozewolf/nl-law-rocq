# nl-law-rocq: Dutch law, checked in Rocq

Two slices so far:

1. **Box-1 income tax 2026** (Wet IB 2001), below.
2. **Bezit en houderschap** (possession, Burgerlijk Wetboek Boek 3, Titel 5,
   art. 3:107–3:125), see [Slice 2](#slice-2-bezit-en-houderschap-bw-3107-3125).

Plus **red-green-refactor cycles** that treat the statute as a buggy codebase:
find one defect in the law (Red, a counterexample), propose the smallest
amendment that fixes it (Green), and clean up the proofs (Refactor). See
[Red-green-refactor cycles](#red-green-refactor-cycles) and
[`docs/cycles/`](docs/cycles/README.md).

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
3. **A negative marginal rate inside the arbeidskorting.** Clause b starts at
   € 11.965, but clause a only reaches its € 996 cap at € 11.965,40
   (8,324% × 11.965 = € 995,97). For those 40 cents the credit grows at
   39,333%, faster than the 35,75% levy, so the net levy *falls* at
   −3,583% (`mr_B1b`, `step_in_ak_window`). The effect is tiny (1,4 cents in
   total) but real in the statutory text. The Belastingdienst table
   ("€ 996 + 31,009% × (…− € 11.965)") quietly smooths it away, and at
   € 11.965 the statute gives € 995,97 where the table gives € 996
   (`ak_at_11965`).
4. **AOW-age AHK.** By arts. 8.3–8.6 and art. 12 Wfsv, an AOW-age person keeps
   17,85/35,75 of the credit: € 1.555,32 at low income, while the
   Belastingdienst table shows € 1.556 (`ahk_aow_below_published`). The
   phase-out rate 3,195% matches. The Belastingdienst's footnote attributes
   such differences to rounding. For an AOW-age person the top marginal rate
   is 52,75% rather than 56,01% (`aow_step_100k`).

## Simplifications (please read)

- Box 1 only, for one wage earner with no deductions and no partner. Not
  modelled: box 2 and box 3; inkomensafhankelijke combinatiekorting,
  ouderenkorting, alleenstaande-ouderenkorting, jonggehandicaptenkorting;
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
- Ownership and other property law (Boek 5, art. 3:84 ff., 3:86, 3:99) are
  out of scope.

## Red-green-refactor cycles

Each cycle is one PR with three commits and a write-up in
[`docs/cycles/`](docs/cycles/README.md):

1. **Red**: read the statute, find one real defect (a step that fails, a
   provision that never triggers, or two articles that contradict or decide
   each other) and pin it down with a counterexample (QEX) under a faithful
   encoding of the current text.
2. **Green**: the smallest amended rule that resolves it, proved to handle the
   QEX and to agree with the current text where that text is not defective;
   worded as a suggested wetswijziging.
3. **Refactor**: improve the code without changing any existing statement
   (`make statements` prints every statement, so a refactor can be diffed).

| Date | Defect | Files |
|---|---|---|
| 2026-12-07 | 3:105 lid 2 and 3:125 lid 2 decide each other: a lost good found by someone else just before acquisitive prescription completes has two self-consistent owners | `Verjaring105.v`, `Verjaring105Wijziging.v`, `Termijnen.v` |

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
```

`make audit` runs `scripts/audit.sh`. It first checks that every
`theories/*.v` is listed in `_CoqProject` (a file outside it would be neither
built nor audited). Then it checks two lists and fails on any
`Axioms:` output or if the number of `Closed under the global context` lines
differs from the number of `Print Assumptions` lines (no fixed threshold):

1. the headline list `theories/Assumptions.v` (111 theorems: 28 income tax,
   74 possession, 9 from the cycles);
2. every `Theorem`, `Lemma` and `Example` in the project, collected
   automatically (currently 286: 139 theorems, 70 lemmas, 77 examples; the
   possession slice has 164 of them, the 2026-12-07 cycle 18).

A clean build takes about 25 s. CI (`.github/workflows/build.yml`) runs the
same steps in the `rocq/rocq-prover:9.2` container.

## Sources

`sources/` contains unmodified copies of the official consolidated XML of the
Wet inkomstenbelasting 2001 (BWBR0011353, version 2026-01-01_1) and the Wet
financiering sociale verzekeringen (BWBR0017745, version 2026-01-01_0), from
the Dutch government's public repository
<https://repository.officiele-overheidspublicaties.nl/bwb/>. Under art. 11 of
the Dutch Auteurswet (Copyright Act), statutes are not subject to copyright.

## License

Copyright (c) 2026 Jeroen Bloemscheer.

Licensed under the **European Union Public Licence v. 1.2 (EUPL-1.2)**; see
[`LICENSE`](LICENSE) (official English text, SPDX identifier `EUPL-1.2`).
The statute texts in `sources/` are public-domain government publications and
are not covered by this licence.

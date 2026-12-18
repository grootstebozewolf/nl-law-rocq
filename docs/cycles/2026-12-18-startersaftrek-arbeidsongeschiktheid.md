# Cycle 13 (2026-12-18): art. 3.78a lid 1 Wet IB 2001 lets the startersaftrek bij arbeidsongeschiktheid gelden where lid 4 states no amount

Stacked on PR #14 (cycle 12, branch `cycle/2026-12-17-desinvestering-per-aftrek`),
itself stacked on #13, #12, #11, #10 and #9. At the start of this cycle PRs #9 to
#14 were open and unmerged (checked with `gh pr list`; #1 to #8 are merged), so
this PR is stacked on the newest, #14; base commit `f0fa545`. Yesterday's PR
(#14) is **not merged**.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository are taken. (2) Vacuous provisions: none new taken. (3) Conflicts
next to the covered area: yesterday's cycle stayed in the investeringsaftrek
(art. 3.40 to 3.47). Today's cycle reads the next paragraph, the
ondernemersaftrek (art. 3.74 to 3.79a), and compares the three starter
provisions that share one opening ("in een of meer van de vijf voorafgaande
kalenderjaren geen ondernemer was"). Art. 3.76 lid 3 and art. 3.77 lid 2 each
cap that increase at twice. Art. 3.78a lid 1 does not, and lid 4 prices only
zero, one or two prior years. That gave the defect.
Other candidates looked at and not taken: a loss under lid 5, where "niet meer
dan hetgeen aan winst is genoten" is a minimum that art. 3.76 lid 5 would set
"op nihil" and art. 3.78a does not (a policy question; the QEX has a profit
above every amount); the three amounts, unmoved since 2007 (a policy choice,
not a conflict inside the text).

## Read: the defect in plain language

The startersaftrek bij arbeidsongeschiktheid (art. 3.78a) is one of the five
parts of the ondernemersaftrek (art. 3.74 onderdeel d). The MKB-winstvrijstelling
(art. 3.79a) is 12,7% of the profit after that joint amount. Lid 1 says the
deduction **geldt** for an entrepreneur who:

* was not an entrepreneur in one or more of the five preceding calendar years;
* has a qualifying disability benefit (lid 2) or Wajong arbeidsondersteuning;
* does not meet the 1225-hour urencriterium but does meet the 800-hour
  verlaagd-urencriterium (lid 3);
* has not reached the AOW age at the start of the year;
* is not continuing an enterprise under art. 14c of the Wet Vpb 1969.

Lid 1 says nothing about how often the deduction was already applied. Its two
sister provisions in the same paragraph do. Art. 3.76 lid 3 raises the
zelfstandigenaftrek for the same five-year test "en bij hem in die periode
niet meer dan tweemaal zelfstandigenaftrek is toegepast". Art. 3.77 lid 2
raises the S&O deduction "en aan hem voor die periode met betrekking tot ten
hoogste twee kalenderjaren een S&O-verklaring is afgegeven".

Lid 4 then states the amount for exactly three cases, each capped at the profit:

* onderdeel a: not applied in the five preceding years: € 12 000 (printed
  with a space);
* onderdeel b: applied in one year: € 8000;
* onderdeel c: applied in two years: € 4000.

There is no onderdeel for three or more. Sanne is a realistic fourth year.
She was not an entrepreneur in 2022, which is still one of the five years
before 2026, so lid 1's opening still holds. She applied the deduction in
2023, 2024 and 2025 (three prior years). In those years lid 4 did have an
amount: 2023 was her first year (onderdeel a, € 12 000), 2024 her second
(onderdeel b, € 8 000), 2025 her third (onderdeel c, € 4 000). In 2026 she
works 900 hours, has a WIA benefit, is under the AOW age, is not a 14c
continuer, and has € 20.000 profit. Lid 1 says the deduction geldt. None of
onderdelen a, b or c matches. The statute states **no amount**. The
ondernemersaftrek, which is the joint amount of the five parts, and the
MKB-winstvrijstelling, which is a percentage of the profit after that joint
amount, then have no amount either.

A fifth year is the same shape for as long as 2022 is still inside the five
(2027: four prior years, 2022 still a year without an enterprise). The
general fact is the one that is proved: every entrepreneur for whom lid 1
holds, with the deduction applied in three or more of the five preceding
years, gets no amount.

Defect class: **conflicting rules** (lid 1 says the deduction applies; lid 4
does not state what it is).

## The statute

Official consolidated text, BWBR0011353, version 2026-01-01_1 (in
`sources/`) and 2026-02-21_0 (the latest consolidation; same text for these
articles). Extracts, version history and the amending acts in
[`sources/IB2001_art3.78a_startersaftrek_arbeidsongeschiktheid_2007-2026.txt`](../../sources/IB2001_art3.78a_startersaftrek_arbeidsongeschiktheid_2007-2026.txt).

> **Art. 3.74.** De ondernemersaftrek is het gezamenlijke bedrag van: a. de
> zelfstandigenaftrek; b. de aftrek voor speur- en ontwikkelingswerk; c. de
> meewerkaftrek; d. de startersaftrek bij arbeidsongeschiktheid, en e. de
> stakingsaftrek.

> **Art. 3.76 lid 3.** 3. Indien de ondernemer in een of meer van de vijf
> voorafgaande kalenderjaren geen ondernemer was en bij hem in die periode
> niet meer dan tweemaal zelfstandigenaftrek is toegepast, wordt de
> zelfstandigenaftrek verhoogd met € 2123.

> **Art. 3.77 lid 2.** 2. Indien de ondernemer in een of meer van de vijf
> voorafgaande kalenderjaren geen ondernemer was en aan hem voor die periode
> met betrekking tot ten hoogste twee kalenderjaren een S&O-verklaring is
> afgegeven, wordt de aftrek voor speur- en ontwikkelingswerk verhoogd met
> € 7.996.

> **Art. 3.78a lid 1.** 1. De startersaftrek bij arbeidsongeschiktheid geldt
> voor de ondernemer die in een of meer van de vijf voorafgaande
> kalenderjaren geen ondernemer was, in het kalenderjaar recht heeft op een
> arbeidsongeschiktheidsuitkering als bedoeld in het tweede lid, of in het
> kalenderjaar recht heeft op arbeidsondersteuning op grond van de Wet
> arbeidsongeschiktheidsvoorziening jonggehandicapten, niet voldoet aan het
> urencriterium maar wel aan het verlaagde-urencriterium, bedoeld in het
> derde lid, en bij het begin van het kalenderjaar de pensioengerechtigde
> leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet,
> nog niet heeft bereikt. De eerste volzin is niet van toepassing voor de
> ondernemer die met toepassing van artikel 14c van de Wet op de
> vennootschapsbelasting 1969 een onderneming voortzet of mede voortzet
> waarbij dit voortzetten een aanvang heeft genomen in het kalenderjaar of
> in een van de vijf daaraan voorafgaande kalenderjaren.

> **Art. 3.78a lid 3 and 5.** 3. Onder verlaagd-urencriterium wordt verstaan
> hetgeen op de voet van artikel 3.6 onder urencriterium zou worden verstaan
> bij vervanging in het eerste lid van dat artikel van 1225 uren door 800
> uren. [...] 5. Voor de toepassing van dit artikel wordt onder winst
> verstaan het gezamenlijke bedrag van de winst die de belastingplichtige
> als ondernemer uit een of meer ondernemingen geniet.

> **Art. 3.78a lid 4.** 4. De startersaftrek bij arbeidsongeschiktheid
> bedraagt: a. indien bij de ondernemer in de vijf voorafgaande
> kalenderjaren deze aftrek niet is toegepast: € 12 000, maar niet meer dan
> hetgeen aan winst is genoten; b. indien bij de ondernemer in de vijf
> voorafgaande kalenderjaren met betrekking tot één jaar deze aftrek is
> toegepast: € 8000, maar niet meer dan hetgeen aan winst is genoten; c.
> indien bij de ondernemer in de vijf voorafgaande kalenderjaren met
> betrekking tot twee jaren deze aftrek is toegepast: € 4000, maar niet meer
> dan hetgeen aan winst is genoten.

> **Art. 3.79a.** De MKB-winstvrijstelling bedraagt 12,7% van het
> gezamenlijke bedrag van de winst die de belastingplichtige als ondernemer
> geniet uit een of meer ondernemingen (paragraaf 3.2.2) nadat dit bedrag is
> verminderd met de ondernemersaftrek (paragraaf 3.2.4).

> **Art. 3.6 lid 1.** 1. In deze afdeling en de daarop berustende bepalingen
> wordt verstaan onder urencriterium: het gedurende het kalenderjaar
> besteden van ten minste 1225 uren aan werkzaamheden voor een of meer
> ondernemingen waaruit de belastingplichtige als ondernemer winst geniet,
> indien: [...] b. de ondernemer in een of meer van de vijf voorafgaande
> kalenderjaren geen ondernemer was.

The amounts are printed as in the XML: "€ 12 000" with a space, "€ 8000" and
"€ 4000" with no separator. Below, € 12.000, € 8.000 and € 4.000 are those
amounts.

## Red: the counterexample (`theories/StartersaftrekArbeidsongeschiktheid.v`)

Encoding. Lid 1 is `sa_lid1`: the first sentence, and not a 14c continuer.
Lid 4 is `sa_bedrag`, an `option Z`: `Some` of the minimum of the statutory
amount and the winst for 0, 1 and 2 prior years, `None` otherwise. The
deduction `sa_aftrek` is that amount where lid 1 holds, and zero where lid 1
fails. `None` is not zero: the statute has not stated an amount. Art. 3.74
(`sa_oa`) adds the other four parts, an input; a missing startersaftrek
makes the joint amount missing. Art. 3.79a (`sa_mkb`) is 12,7% (127/1000,
truncating) of the profit after that joint amount; a missing joint amount
makes the vrijstelling missing.

Abstractions: the hours are a number (art. 3.6 lid 2, which activities do
not count, is folded into it; for Sanne, art. 3.6 lid 1 onderdeel b makes
the "grotendeels" test unnecessary, because she was not an entrepreneur in
one of the five preceding years). The AOW age is a boolean (art. 7a AOW is
not modelled). Which lid 2 statute, or Wajong arbeidsondersteuning, gives
the right is one boolean. The number of prior applications is a `nat`.
"Niet meer dan de winst" is `Z.min`; a loss can make it negative, and this
article, unlike art. 3.76 lid 5, does not say "op nihil". The QEX profit is
above every statutory amount, so the cap does not bind.

| Theorem | Statement |
|---|---|
| `sa_qex_lid1` | **QEX**: Sanne meets lid 1 |
| `sa_qex_lid4` | **QEX**: lid 4 is `None` (three prior years) |
| `sa_qex_aftrek` | **QEX**: the deduction is `None`, not zero |
| `sa_qex_oa`, `sa_qex_mkb` | **QEX**: ondernemersaftrek and MKB-winstvrijstelling are `None`, for any amount of the other four parts |
| `sa_grens_twee` | the same facts with two prior years: lid 1 holds and the amount is € 4.000 |
| `sa_lid4_drie` | at a profit of at least € 12.000 the three onderdelen are € 12.000, € 8.000 and € 4.000 |
| `sa_plafond_voorbeeld` | profit € 3.000, no prior year: the amount is € 3.000 |
| `sa_lid4_bepaald_tot_twee`, `sa_lid4_geen_vanaf_drie` | an amount exactly for 0, 1 and 2 prior years; `None` from 3 |
| `sa_gap` | **general**: lid 1 and three or more prior years: lid 4, the deduction, the ondernemersaftrek and the MKB-winstvrijstelling are all `None` |

## History: which act introduced the wording

* **Stb. 2006, 682** (Belastingplan 2007, Kamerstuk 30 804; signed 14 December
  2006, published 22 December 2006, in force 1 January 2007, art. XXVII),
  art. I D inserted art. 3.78a. Lid 1 has no cap. Lid 4 has the three cases
  and the three amounts, already "€ 12 000", "€ 8000" and "€ 4000". The age
  test is "de leeftijd van 65 jaar". No arbeidsondersteuning clause (a Wajong
  *uitkering* is already lid 2 onderdeel d). Art. XXVII lid 2: the article
  applies first to someone who becomes an entrepreneur after 31 December 2006.
  The omission is in this text. Confirmed in BWBR0011353/2007-01-01_0, and
  still there in 2009-01-01_0.
* **Stb. 2009, 580** (Kamerstuk 31 780; signed 3 December 2009), art. Iu B,
  inserted the arbeidsondersteuning clause and renamed lid 2 onderdeel d to
  the Wet werk en arbeidsondersteuning jonggehandicapten. In force 1 January
  2010 by **Stb. 2009, 581**. The whole act, so this article too. Lid 4
  unchanged. Still so in 2012-01-01_0.
* **Stb. 2012, 669** (Overige fiscale maatregelen 2013; signed 20 December
  2012, in force 1 January 2013, art. XXXV), art. I E: «de leeftijd van 65
  jaar» in the first sentence of lid 1 becomes the AOW age of art. 7a lid 1
  AOW. Lid 4 unchanged.
* **Stb. 2014, 270** (Invoeringswet Participatiewet, Kamerstuk 33 161; signed
  2 July 2014, published 15 July 2014), art. XVI A, renames "Wet werk en
  arbeidsondersteuning jonggehandicapten" back to "Wet
  arbeidsongeschiktheidsvoorziening jonggehandicapten" in lid 1 and lid 2.
  In force 1 January 2015 by **Stb. 2014, 271** (art. XVI is not among the
  articles that besluit excepts). This is the bron of the text in force. It
  did not add the arbeidsondersteuning clause and it did not replace 65 with
  the AOW age; those were already in the text. It left the defect as it was
  in 2007. Lid 4 in 2015-01-01_0, 2026-01-01_1 and 2026-02-21_0 is the 2007
  text.

So: the defect dates from the insertion, Stb. 2006, 682. The current wording
of lid 1 is from Stb. 2014, 270 only for the name of the Wajong act.

## Green: the proposed amendment (`theories/StartersaftrekArbeidsongeschiktheidWijziging.v`)

Suggested wetswijziging:

> In artikel 3.78a, eerste lid, eerste volzin, van de Wet inkomstenbelasting 2001 wordt «en bij het begin van het kalenderjaar de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, nog niet heeft bereikt.» vervangen door: bij het begin van het kalenderjaar de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, nog niet heeft bereikt, en bij wie in de vijf voorafgaande kalenderjaren niet meer dan tweemaal deze aftrek is toegepast.

Why this form. The cap is the one art. 3.76 lid 3 already uses ("niet meer
dan tweemaal"), placed on "deze aftrek", which is what lid 4 counts. "Niet
meer dan tweemaal" is 0, 1 or 2: exactly onderdelen a, b and c. Lid 4, lid 5
and the second sentence of lid 1 are not touched. The "en" that now introduces
the age clause introduces the cap instead, so the first sentence still ends
on one conjunction.

What is proved (relative to the model of the Red file; the hours, the right
to a benefit, the AOW age, the 14c fact, the count and the winst stay inputs):

| Theorem | Statement |
|---|---|
| `sa_nieuw_qex_lid1` | **QEX resolved**: the amended lid 1 does not hold for Sanne |
| `sa_nieuw_qex_nul` | **QEX resolved**: the deduction is `Some 0` |
| `sa_nieuw_qex_oa`, `sa_nieuw_qex_mkb` | with no other ondernemersaftrek: joint amount € 0, MKB-winstvrijstelling € 2.540 (12,7% of € 20.000; the division is exact) |
| `sa_nieuw_lid4_bepaald` | whenever the amended lid 1 holds, lid 4 returns `Some` |
| `sa_nieuw_totaal` | the amended deduction always returns `Some` |
| `sa_nieuw_oa_totaal`, `sa_nieuw_mkb_totaal` | so do the ondernemersaftrek and the MKB-winstvrijstelling |
| `sa_nieuw_gelijk_tot_twee` | at most two prior years: identical to the current deduction |
| `sa_nieuw_gelijk_zonder_lid1` | where lid 1 already fails: identical (both zero) |
| `sa_nieuw_verschil_alleen_gat` | they differ only where lid 1 holds and the count is at least 3 |

Nothing is claimed about a year in which the count is not a number of
applications. The count is a `nat`. Not claimed: that the Belastingdienst
already refuses the fourth year, or what "toegepast" means in a year whose
amount lid 4 did not state (the QEX's three prior years are years lid 4 does
price).

### Lint (against the BWB XML, `make lint`, lines `2026-12-18` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml` and against a fresh
download of 2026-02-21_0 (same text for these articles). Result: **all pass**.

* art. 3.78a lid 1: the anchor «en bij het begin van het kalenderjaar de
  pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de
  Algemene Ouderdomswet, nog niet heeft bereikt.» occurs exactly once;
* art. 3.78a lid 4: onderdeel a («deze aftrek niet is toegepast»), onderdeel b
  («met betrekking tot één jaar deze aftrek is toegepast») and onderdeel c
  («met betrekking tot twee jaren deze aftrek is toegepast») each exist, and
  each anchor occurs exactly once in the lid;
* art. 3.78a lid 5, the winst the cap refers to, exists;
* art. 3.78a lid 3, the 800 hours for the 1225, exists;
* the contrast caps exist: art. 3.76 lid 3 «niet meer dan tweemaal
  zelfstandigenaftrek is toegepast», art. 3.77 lid 2 «ten hoogste twee
  kalenderjaren een S&O-verklaring is afgegeven»;
* art. 3.74 names «de startersaftrek bij arbeidsongeschiktheid» (the article
  has no numbered leden, so the citation without a lid is unambiguous);
* art. 3.79a takes the profit «nadat dit bedrag is verminderd met de
  ondernemersaftrek».

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=<Green commit 9064ff2>`: every statement unchanged, 689 statements of
that commit, 697 now):

* **The cap as a parameter.** `sa_lid1_met` and `sa_aftrek_met` take the
  prior-use cap as a function `nat -> bool`. The current rule is the instance
  `sa_cap_geen` (the cap always holds): `sa_lid1_met_geen`, `sa_aftrek_is_met`.
  The amended rule is the instance `sa_cap_twee` (`Nat.leb` of 2):
  `sa_lid1_nieuw` and `sa_aftrek_nieuw` are that instance
  (`sa_lid1_nieuw_met`, `sa_aftrek_nieuw_met`, `sa_cap_twee_le`).
* **Lid 4 characterised.** `sa_bedrag_some_iff`: an amount exactly when the
  count is at most 2. `sa_aftrek_met_totaal`: any cap that fires only then
  makes the deduction total. `sa_aftrek_met_gelijk`: where the count is
  already one lid 4 prices, or lid 1 already fails, a cap that accepts every
  such count agrees with the current deduction.
* **The Green proofs through those lemmas.** `sa_nieuw_lid4_bepaald`,
  `sa_nieuw_totaal`, `sa_nieuw_gelijk_tot_twee` and
  `sa_nieuw_gelijk_zonder_lid1` are applications of them. The QEX proofs stay
  `vm_compute`.

* **Checks.** Build, `make check-admits`, `make audit` (428 headline, 697
  overall, all closed; unique names pass, 1330 names), `make lint` and
  `make quotes` on this write-up (10 of 10) pass. The two files compile in
  about a second.

## Second reading

A separate re-read on 2026-12-18 against freshly downloaded official texts
(BWBR0011353 versions 2007-01-01_0, 2009-01-01_0, 2010-01-01_0, 2012-01-01_0,
2013-01-01_0, 2014-01-01_0, 2015-01-01_0 and 2026-02-21_0; Stb. 2006, 682,
2009, 580, 2009, 581, 2012, 669, 2014, 270 and 2014, 271, from
zoek.officielebekendmakingen.nl), and against `sources/BWBR0011353_2026-01-01_1.xml`:

* the statute quotes of this write-up: verbatim (`make quotes`, 10 of 10
  fragments, against the copy in `sources/`; 2026-02-21_0 has the same text
  for arts. 3.6, 3.74, 3.76, 3.77, 3.78a and 3.79a);
* the lint of the amendment against 2026-01-01_1: all pass; the anchors are
  in text that 2026-02-21_0 shares;
* Stb. 2006, 682 art. I D and art. XXVII lid 2; Stb. 2009, 580 art. Iu B;
  Stb. 2009, 581 (in force 1 January 2010); Stb. 2012, 669 art. I E;
  Stb. 2014, 270 art. XVI A; Stb. 2014, 271 enig artikel lid 1 (art. XVI not
  excepted): each wijzigingsopdracht confirmed;
* the bron chain of the consolidations that were opened matches those acts,
  and lid 4 does not change in any of them.

Not re-checked by a second reading: the BWB versions between the dates above
(not downloaded), and any consolidatie after 2026-02-21_0.

## Provenance of the findings

* **proved in Rocq**: the QEX (lid 1 holds, lid 4 and the two downstream
  amounts are `None`), the boundary at two prior years, the three amounts,
  the general gap; the fix (QEX resolved to zero, lid 4 total wherever the
  amended lid 1 holds, the deduction and the two downstream amounts total,
  identical at two or fewer prior years and wherever lid 1 already fails,
  different only in the gap), relative to the model above.
* **second reading**: statute quotes, the lint, the six Staatsblad texts and
  the consolidations listed above.
* **reading**: that the contrast with art. 3.76 lid 3 and art. 3.77 lid 2 is
  the cap lid 1 is missing; that a loss under lid 5 is outside this defect;
  that the amounts have not moved since 2007 in the versions that were opened.

## Not checked

Parliamentary history was not read: not the MvT of Belastingplan 2007
(Kamerstukken 30 804), not the MvT of the Wajong act (Kamerstukken 31 780),
not the MvT of Overige fiscale maatregelen 2013, not the MvT of the
Invoeringswet Participatiewet (Kamerstukken 33 161). Only the
wijzigingsopdrachten and the two inwerkingtredingsbesluiten above. No case
law, Belastingdienst practice or literature was searched. No claim is made
about how a court would decide the QEX today, or about whether "toegepast"
in lid 4 includes a year in which lid 4 itself stated no amount.

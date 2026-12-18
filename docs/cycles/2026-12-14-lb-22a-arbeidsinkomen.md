# Cycle 9 (2026-12-14): art. 22a lid 2 onderdeel c Wet LB 1964 measures the third step of the arbeidskorting on "het arbeidsinkomen", a word the Wet LB does not define

Stacked on PR #10 (cycle 8, branch
`cycle/2026-12-13-partner-een-partner-rangorde`), itself stacked on #9 to #4. At
the start of this cycle PRs #4 to #10 were open and unmerged (checked with
`gh pr list`; the branches `feat/bezit-3-107` and `feat/eigendom-boek5` have no
open PR), so this PR is stacked on the newest, #10; base commit `ecd6bef`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository (column III, cycle 3; the arbeidskorting rounding window,
cycle 4; the combinatiekorting, cycle 5; ouderenkorting, cycle 6; partner,
cycles 7 and 8) are all taken. (2) Vacuous provisions: no new one found in
art. 8.7 to 8.19 and 10.1/10.6b/10.7 (read; see "Read" below). (3) Conflicts next
to the covered area: art. 22a Wet LB 1964, the wage-tax twin of art. 8.11,
which cycle 4 only mentioned ("same figures"). Comparing its four onderdelen
word by word with art. 8.11 lid 2 gave this defect.

## Read: the defect in plain language

Art. 8.11 lid 2 Wet IB 2001 and art. 22a lid 2 Wet LB 1964 give the same
arbeidskorting in four steps (a, b, c, d) with the same figures; art. 22d Wet
LB makes the figures follow the annual indexation of the Wet IB. In the Wet
IB every step is measured on "het arbeidsinkomen", defined in art. 8.1 lid 1
onderdeel e. In the Wet LB onderdelen a, b and d are measured on "dat loon"
(the "loon uit tegenwoordige arbeid" of the opening words), and b and d add
"bij een tijdvakloon op jaarbasis". Onderdeel c alone says "van het
arbeidsinkomen voor zover dat meer bedraagt dan € 25.845": copied word for word
from the Wet IB. "Arbeidsinkomen" occurs nowhere else in the Wet LB (checked in
the whole consolidation 2026-10-08_0) and its only definition is limited to
"dit hoofdstuk" (hoofdstuk 8) of the Wet IB.

So for the third step the Wet LB leaves open what is compared with
€ 25.845: the loon on annual basis (as a, b, d), the loon of the tijdvak as
paid (c lacks "op jaarbasis"; a monthly loon never passes € 25.845), or the
werknemer's arbeidsinkomen in the sense of the Wet IB (loon plus profit; the
employer does not know it). The three readings give different arbeidskorting
for the same werknemer. Withholding is not final tax (the Wet IB assessment
settles it), but the Wet IB's own second sentence of art. 8.11 lid 2 makes the
amount "volgens artikel 22a" a floor of the assessed arbeidskorting, so the
open base also reaches the assessment.

Class: **text** (undefined term; inconsistent base within one lid).

## Statute

> **Art. 22a lid 2 Wet LB 1964** (BWBR0002471, 2026-10-08_0). De arbeidskorting
> wordt berekend over het loon uit tegenwoordige arbeid en bedraagt:
> a. 8,324% van dat loon met een maximum van € 996, vermeerderd met:
> b. 31,009% van dat loon voorzover dit bij een tijdvakloon op jaarbasis meer
> bedraagt dan € 11.965, waarbij de som van de bedragen berekend op de voet van
> de onderdelen a en b niet meer bedraagt dan € 5.300, alsmede vermeerderd met:
> c. 1,950% van het arbeidsinkomen voor zover dat meer bedraagt dan € 25.845,
> waarbij de som van de bedragen berekend op de voet van de onderdelen a, b en c
> niet meer bedraagt dan € 5.685, en verminderd, doch niet verder dan tot nihil,
> met: d. 6,51% van dat loon voorzover dit bij een tijdvakloon op jaarbasis meer
> bedraagt dan € 45.592.

> **Art. 8.1 lid 1 onderdeel e Wet IB 2001.** In dit hoofdstuk en de daarop
> berustende bepalingen wordt verstaan onder: [...] e. arbeidsinkomen: het
> gezamenlijke bedrag van hetgeen door de belastingplichtige met tegenwoordige
> arbeid is genoten als winst uit een of meer ondernemingen, loon en resultaat
> uit een of meer werkzaamheden.

Art. 8.11 lid 2 eerste volzin Wet IB 2001 onderdeel c has the same words
("1,950% van het arbeidsinkomen voor zover dat meer bedraagt dan € 25.845"),
where they are at home. Art. 22d Wet LB replaces "bedragen en percentages"
only, not the base words. Extracts: `sources/LB1964_art22a_lid2_onderdeel_c_2019-2026.txt`.

## QEX

`theories/LoonbelastingArbeidskorting.v`. [`lb_ak_met gc w`] transcribes art. 22a
lid 2 for a loon on annual basis `w`, with the amount compared in onderdeel c as
an explicit input `gc`; the three readings are `lezing_jaarbasis`,
`lezing_tijdvak`, `lezing_ib`.

Esther, werknemer, loon € 40.000 on annual basis, paid monthly (€ 3.333,33 per
tijdvak):

* no other income: R1 (annual loon) € 5.576,0225 (`qex_jaarbasis`); R2 (loon of
  the tijdvak) € 5.300 (`qex_tijdvak`); R1 and R2 differ by € 276,0225
  (`qex_verschil_variant1`);
* with € 20.000 profit from a side business (arbeidsinkomen € 60.000): R3 gives
  € 5.685 (`qex_ib`); `qex_lezingen_verschillen`: R1, R2 and R3 are pairwise
  different for these two persons.

How far the open term can move the credit: for a loon from € 25.845 on at most
€ 385 (`lb_ak_grondslag_spreiding_hoogstens_385`), attained at € 45.592
(`lb_ak_grondslag_spreiding_bereikt`); for lower loon at most € 5.685 minus the
amount of a and b (`lb_ak_grondslag_spreiding`). Also proved: R1 is exactly the
Wet IB credit `Kortingen.ak` (`lezing_jaarbasis_is_ak`).

Faithfulness and abstractions: clauses a, b, d and the caps use the figures of
`Params2026` (2026); art. 22a lid 3 (what counts as loon), the withholding
tables (art. 25 Wet LB) and the second sentence of art. 8.11 lid 2 Wet IB are
not modelled. That the text does not decide between R1, R2 and R3 is **reading**,
not a theorem: Rocq proves only that the three give different amounts.
How the Belastingdienst applies the text in the loonbelastingtabellen (very
likely R1) was not checked.

## Amending act behind the wording

BWB metadata (version list of BWBR0002471, 2019-01-01_3 against 2020-01-01_0 to
_4): the four-step wording with "c ... van het arbeidsinkomen" first appears in
the version of **2020-01-01**; the 2019 text has three steps (a, b, and d-like
"c. ... van dat loon"). The BWB attributes the 2020-01-01 versions to the
annual indexation Stcrt. 2019, 66707, which only replaces figures. The
structure comes from **Stb. 2019, 510** (Wet van 18 december 2019, Belastingplan
2020), **art. XX** (which amends the Belastingplan 2019): onderdeel E, amending
art. XV onderdeel D of the Belastingplan 2019, under 3: "In het tweede lid
wordt, onder verlettering van onderdeel c tot d, een onderdeel ingevoegd,
luidende: c. 1,601% van het arbeidsinkomen voor zover dat meer bedraagt dan
€ 20.450, waarbij [...]". The same onderdeel c was inserted word for word into
the Wet IB 2001 by onderdeel A under 7 of the same article (art. 8.11 lid 2).
So the likely cause is copy-paste of the Wet IB insertion into the Wet LB.
The Belastingplan 2019 itself (Stb. 2018) was not opened in this cycle.
Date of the act: 18 december 2019; first effect 2020-01-01. Parliamentary
history (memorie van toelichting, amendments) was **not** read.

## Proposed amendment (suggested wetswijziging)

> **Artikel I.** In artikel 22a, tweede lid, onderdeel c, van de Wet op de
> loonbelasting 1964 wordt "van het arbeidsinkomen voor zover dat meer bedraagt
> dan" vervangen door "van dat loon voorzover dit bij een tijdvakloon op
> jaarbasis meer bedraagt dan".
>
> **Artikel II.** Deze wet treedt in werking met ingang van 1 januari van het
> kalenderjaar volgend op de bekendmaking.

Alternative not chosen: define "arbeidsinkomen" in the Wet LB. It would make the
withholding depend on income the employer cannot see.

Rocq: `theories/LoonbelastingArbeidskortingWijziging.v`. The amended rule is
`lb_ak_nieuw w = lb_ak_met w w` (base = loon on annual basis, no open input).
Proved: the QEX is resolved, the credit depends on the loon on annual basis
only (`nieuw_qex_onafhankelijk`, `nieuw_qex_esther`: both Esthers get
€ 5.576,0225); it is reading R1 (`nieuw_is_lezing_jaarbasis`); under the
presumption arbeidsinkomen = loon it equals the Wet IB credit
(`nieuw_gelijk_ak_als_arbeidsinkomen_is_loon`, conditional); it equals every
reading whose base and loon stay up to € 25.845 (`nieuw_gelijk_zolang_c_niet_telt`);
it lies between the readings with a base not above and not below the loon
(`nieuw_tussen_lezingen`); bounds `nieuw_grenzen`.
No Axiom, Parameter, Admitted, admit or give_up (`make check-admits`, `make audit`).
Not proved: that the amended text matches the current withholding practice.

### Lint against the BWB XML

`make lint` (line `2026-12-14` of `lint.tsv`), against
`sources/BWBR0002471_2026-10-08_0.xml`:

* art. 22a exists exactly once; lid 2 exists; the replaced words "van het
  arbeidsinkomen voor zover dat meer bedraagt dan" occur verbatim exactly once
  in lid 2 (in onderdeel c): OK;
* onderdeel c exists (a to d); the inserted words "dat loon voorzover dit bij
  een tijdvakloon op jaarbasis meer bedraagt dan" occur verbatim in onderdelen b
  and d of the same lid (checked by script): the new wording is the existing
  wording of its neighbours;
* cross-references: art. 22a is not renumbered, art. 22d (which cites 22a) still
  points at the intended article; the Wet IB 2001 side (art. 8.11, 8.1) is not
  changed: OK;
* no article or lid is inserted, so no free-number check is needed.

## Second reading

A separate pass after Green, re-fetching the official texts instead of using
the working copies (BWB XML of BWBR0002471 2026-10-08_0, the latest in the
version list, byte-identical to `sources/`; BWBR0011353 2026-02-21_0, the latest
Wet IB consolidation; Stb. 2019, 510 from repository.overheid.nl), and
checking whitespace-normalised:

* verbatim: art. 22a lid 2 complete (onderdelen a to d, as quoted above); art.
  8.1 lid 1 aanhef and onderdeel e Wet IB; art. 8.11 lid 2 onderdeel c Wet IB
  ("1,950% van het arbeidsinkomen voor zover dat meer bedraagt dan € 25.845");
  art. 22d Wet LB; title and date of Stb. 2019, 510 ("Wet van 18 december
  2019 [...] (Belastingplan 2020)"); Stb. art. XX aanhef ("Het Belastingplan
  2019 wordt als volgt gewijzigd"); onderdeel E ("Artikel XV wordt als volgt
  gewijzigd"), with onderdeel D under 4 and the inserted onderdeel c under 3;
  the Wet IB insertion of the same onderdeel c (1,601%, € 20.450, € 3.764);
* "arbeidsinkomen" occurs exactly once in the whole Wet LB consolidation;
* the lint (`make lint`) re-run on the fresh copy: same result;
* not re-done: the BWB version comparison 2019 against 2020 (done once, from the
  version list; the 2019 text of art. 22a lid 2 has three onderdelen).

Corrected during this pass: none. Still **reading**: that the text decides
nothing between the three bases; the guess that the wording was copied from
the Wet IB insertion (the two insertions are identical, the cause is not known).

## Refactor

* `lb_ak_met_gelijk_ak` (new lemma): the diagonal `lb_ak_met w w = ak w` stated
  once on the functions; `lezing_jaarbasis_is_ak` (statement unchanged) now
  just applies it instead of repeating an unfolding list.
* `lb_ak_mono_grondslag` (new lemma): the credit is monotone in the base of
  onderdeel c; `nieuw_tussen_lezingen` (statement unchanged) is now proved from
  it in two lines instead of unfolding every constant and calling `lia` twice.
* Nothing else touched; `make statements-diff BASE=4cc5017` (the Green commit)
  reports every statement unchanged; the build and `make audit` pass.

## Not checked

Parliamentary history of Stb. 2019, 510 and of the Belastingplan 2019
(Kamerstukken), case law, Belastingdienst practice (Handboek Loonheffingen,
loonbelastingtabellen) and the toelichting of the Stcrt. were not read. No
claim is made about what the Belastingdienst withholds today.

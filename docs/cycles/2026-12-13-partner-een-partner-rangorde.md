# Cycle 8 (2026-12-13): the rule that picks one partner among several candidates names nobody, or two (art. 1.2 lid 3 Wet IB 2001)

Stacked on PR #9 (cycle 7, branch
`cycle/2026-12-12-partner-verpleeghuis-onderdeel`), itself stacked on #8, #7,
#6, #5 and #4. At the start of this cycle PRs #4 to #9 were open and unmerged
(checked with `gh pr list`; the branches `feat/bezit-3-107` and
`feat/eigendom-boek5` have no open PR), so this PR is stacked on the newest, #9; base
commit `74bcbf0`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository (column III, cycle 3; the arbeidskorting window, cycle 4) were
taken in earlier cycles; nothing else known was open. (2) Vacuous provisions:
this cycle looked at art. 8.8, 8.9, 8.9a (the transitional increase for
people born before 1 January 1963: not vacuous, it still applies to everyone
born earlier), 8.10 (the algemene heffingskorting reaches nihil at
€ 78.423,09: harmless, noted in cycle 6), 8.14a lid 5, 8.17 to 8.19, and ran a script over all 514
articles of BWBR0011353 for in-force articles that point at a repealed
article of the same Act. Result: only art. 8.22 (toeslag MKB-beleggingen,
which points at the repealed art. 8.21) and the dated "zoals dat luidde op
31 december ..." references of hoofdstuk 10bis and 10a; art. 8.22 carries the
note "Dit artikel treedt niet meer in werking. Het artikel is ingetrokken
door Stb. 2011/873", so it is dead, not a defect. Art. 1.2 lid 7 (references
to Wmo 2015 art. 1.1.1 "opvang" and art. 2.3.5 lid 2 "beschikking") and lid 4
onderdeel c ("pleegvergoeding" in the Jeugdwet: art. 5.3 gives pleegouders a
"vergoeding") were checked against the Wmo 2015 and Jeugdwet XML: they
resolve. (3) Next to the covered area (art. 1.2, read in cycle 7): lid 3 of
the same article.

Statute text: Wet IB 2001 (BWBR0011353), official XML 2026-01-01_1 in
`sources/`; art. 1.2 is byte-identical (whitespace-normalised) in the latest
consolidation 2026-02-21_0. AWR (BWBR0002320) version 2026-10-01_0, new in
`sources/`. History: the first BWB version of every year 2002 to 2026 (25
versions) of BWBR0011353, and Stb. 2009, 611 and Stb. 2010, 873 from
repository.overheid.nl. Extract:
`sources/IB2001_art1.2_lid3_een_partner_2011-2026.txt` (new).

## Read: the defect in plain language

For the Wet IB 2001, "partner" is the spouse or the notarial cohabitant of art.
5a AWR, plus (art. 1.2 lid 1) anyone registered at the same address who
satisfies one of the onderdelen a to f: a child was born from the relationship
(a), a child recognised (b), reported to a pension scheme as partner (c), a
home together (d), two adults with a minor child registered there (e), partner
the year before (f). Lid 3 says: a person has at most one partner at a time.
If lid 1 would give the taxpayer more than one, then the partner is the one
of art. 5a AWR; if there is none, "degene die op grond van de in het eerste
lid eerstgenoemde categorie" is the partner. "De eerstgenoemde categorie" is
onderdeel a.

That tie-break answers only when exactly one person is in onderdeel a:

* **Nobody in onderdeel a.** A taxpayer lives with two other adults, one
  reported to a pension scheme as partner (c), the other co-owner of the home
  (d); no marriage, no notarial agreement. Lid 1 makes both partners, the first
  sentence of lid 3 allows only one, and the tie-break names nobody. Read
  loosely (lid 3 only restricts, nothing forces a partner) there are three
  admissible outcomes: nobody, the one, the other. Read strictly (a person that
  lid 1 makes a partner stays one unless lid 3 designates someone) there is no
  admissible outcome at all.
* **Two in onderdeel a.** Two co-resident adults each had a child with the
  taxpayer: the tie-break names both, against "slechts één partner": no
  admissible outcome in either reading.

Why it matters: partner status switches on or off combinatiekorting (art.
8.14a), the heffingskortingen, the sharing of box-3 and the toeslagen via
the Awir (art. 3 Awir copies lid 3, see below). A rule that is silent or
self-contradictory for two housemates is not a rule for those who happen to
live that way. In practice the Belastingdienst will have some way of
deciding; the text does not say it.

Defect class: **conflicting rules** (the "one partner" sentence against the
tie-break that names two) with a gap (the tie-break names none); not one of
the other listed classes fits better. Provenance: the Rocq statements are
**proved in Rocq**, relative to the encoding (a reading) below; the quotes are
**second reading**; that practice resolves it some other way is **reading**
and not checked.

## Statute

Art. 1.2 lid 3 (2026): "Een persoon kan op enig moment slechts één partner
hebben. Indien de belastingplichtige op grond van het eerste lid op dat moment
meer dan één partner zou hebben, geldt als partner van de belastingplichtige
degene die ingevolge artikel 5a van de Algemene wet inzake rijksbelastingen
op dat moment als partner wordt aangemerkt; mocht op grond van artikel 5a van
de Algemene wet inzake rijksbelastingen op dat moment geen persoon als partner
zijn aangemerkt, geldt als partner degene die op grond van de in het eerste
lid eerstgenoemde categorie als partner wordt aangemerkt."

Art. 1.2 lid 1 onderdeel a (2026): "uit wiens relatie met de belastingplichtige
een kind is geboren". Art. 5a lid 5 AWR (2026-10-01): "Een persoon kan op enig
moment slechts één partner hebben. [...]" (this is the sentence lid 3 first
sentence repeats; it ties the 5a partners, not the lid 1 persons).

## QEX

`theories/PartnerRangorde.v` (Red). Encoding: a scenario is the persons
registered at the same address, for each person and onderdeel 1 to 6 (a to f)
whether it holds (open-textured, input), and the partner of art. 5a AWR
(input, at most one by 5a lid 5). Lid 3 is the function `gekozen`: with more
than one candidate the 5a partner, else those in onderdeel a. "Consistent
outcome" is spelled out in two readings (`consistent_ruim`,
`consistent_streng`, above); both demand at most one partner, only candidates,
and that whoever lid 3 designates is in.

* `qex_geen_a_niemand_gekozen` (proved in Rocq): scenario one by c, one by
  d: lid 3 designates nobody.
* `qex_geen_a_ruim_drie_uitkomsten` (proved in Rocq): loose reading, three
  admissible outcomes: nobody, 1, 2.
* `qex_geen_a_streng_geen_uitkomst` (proved in Rocq): strict reading, none.
* `qex_twee_a_twee_gekozen`, `qex_twee_a_geen_uitkomst_ruim`,
  `qex_twee_a_geen_uitkomst_streng` (proved in Rocq): two in onderdeel a: lid 3
  designates both; no admissible outcome in either reading.
* `gekozen_5a_gaat_voor` (proved in Rocq): where the text does answer: with a
  5a partner it is that partner.

Abstractions: a scenario is one moment ("op dat moment" and the year
mechanics of lid 2 and lid 4 are not modelled); that the persons are all
registered at the address is assumed; the symmetry of the relation (the
partner of the taxpayer's partner) is not modelled: with three people lid 3
read for each of them separately can even give A -> B, B -> C. That is a
further question, not proved here.

## Amending act behind the wording

The words of lid 3 come from **Stb. 2009, 611** (Wet van 23 december 2009,
"Fiscale vereenvoudigingswet 2010"), art. III onderdeel A ("Artikel 1.2 komt
te luiden: [...] 3. Een persoon kan op enig moment slechts één partner hebben.
[...]"), in werking **2011-01-01** (art. III: "met ingang van 1 januari 2011").
Before that, lid 3 was a different provision ("Als partner kan niet worden
aangemerkt: a. een bloedverwant in de eerste graad [...]"; first BWB versions
2002 to 2010). The text of lid 3 is unchanged in the first version of each
year 2011 to 2026 (sampled, not all 733 BWB versions); lid 1 then had
onderdelen a to d, e and f were added later (see cycle 7), so "eerstgenoemde" stayed
onderdeel a throughout. Stb. 2010, 873 (cycle 7) added lids 5 and 6 but did
not touch lid 3. The same sentence is repeated in art. 3 lid 4 Awir (Stb.
2009, 611 art. XIX, with "in het tweede lid eerstgenoemde categorie"), which
inherits the defect; not modelled.

Correction to cycle 7's write-up: it calls Stb. 2009, 611 "Overige fiscale
maatregelen 2010, dossier 32 130". The title in the Staatsblad XML is
"Fiscale vereenvoudigingswet 2010". Cycle 7's text was left unchanged in that
PR; this is a **second reading** observation.

## Proposed amendment (suggested wetswijziging)

> **Artikel [..]** In artikel 1.2, derde lid, tweede volzin, van de Wet
> inkomstenbelasting 2001 wordt «geldt als partner degene die op grond van de
> in het eerste lid eerstgenoemde categorie als partner wordt aangemerkt»
> vervangen door: geldt als partner degene die als partner wordt aangemerkt
> op grond van het eerste onderdeel van het eerste lid op grond waarvan
> iemand als partner wordt aangemerkt; komen daarvoor meer personen in
> aanmerking, dan geldt de oudste van hen als partner; zijn zij even oud, dan
> geldt degene die de inspecteur onder hen aanwijst als partner.

The 5a partner still goes first. The ranking by letter (a before b, ...,
before f) turns "eerstgenoemde categorie" into "the first category that holds
for anyone"; the oldest and the inspecteur's designation close the tie within
one category. Policy choices are the ranking by letter, "oudste" and the
inspecteur as tie-breaker; other choices (the longest registration at the
address, the taxpayer designates) are equally possible and are a legislator's
call. A parallel amendment of art. 3 lid 4 Awir would be needed
(not drafted or linted here).

`theories/PartnerRangordeWijziging.v` (Green):

* `nieuw_hoogstens_een_partner` (proved in Rocq): at most one partner comes out,
  for every scenario, age order and designation.
* `nieuw_qex_geen_a`, `nieuw_qex_twee_a_oudste`,
  `nieuw_qex_twee_a_gelijk_aangewezen`,
  `nieuw_qex_twee_a_gelijk_zonder_aanwijzing` (proved in Rocq): both QEX
  scenarios get an answer; equally old and no (valid) designation gives
  nobody: the model does not choose for the inspecteur. Not proved: that a
  partner always comes out when there are candidates.
* `nieuw_5a_gaat_voor`, `nieuw_gelijk_bij_hoogstens_een_kandidaat`,
  `nieuw_behoudt_enige_gekozene` (proved in Rocq): unchanged with a 5a
  partner, with at most one candidate, and wherever lid 3 as written
  designated exactly one person.
* `nieuw_kiest_kandidaat` (proved in Rocq): only candidates come out.

No Axiom, Parameter, Admitted, admit or give_up. The age order, the
designation and which onderdelen hold are explicit inputs.

### Lint against the BWB XML

`make lint`, targets in `docs/cycles/lint.tsv` (cycle 2026-12-13), on
BWBR0011353 2026-01-01_1 (art. 1.2 identical in 2026-02-21_0) and BWBR0002320
2026-10-01_0:

| Target | Exists | Anchor | Result |
|---|---|---|---|
| IB art. 1.2 lid 3 | yes (lid 3 exists, art. 1.2 has leden 1 to 10) | "geldt als partner degene die op grond van de in het eerste lid eerstgenoemde categorie als partner wordt aangemerkt" (the words replaced) verbatim, once, in the tweede volzin | pass |
| IB art. 1.2 lid 3 | yes | "Indien de belastingplichtige op grond van het eerste lid op dat moment meer dan één partner zou hebben" verbatim, once (the condition of the tweede volzin) | pass |
| IB art. 1.2 lid 1 | yes | onderdeel a "uit wiens relatie met de belastingplichtige een kind is geboren" and onderdeel f "die in het aan het kalenderjaar voorafgaande kalenderjaar reeds partner van de belastingplichtige was" verbatim, once each (the first and last onderdeel the ranking runs over) | pass |
| AWR art. 5a lid 5 | yes | "Een persoon kan op enig moment slechts één partner hebben" verbatim, once | pass |

Cross-references: the amendment cites art. 1.2 lid 3 only; "het eerste lid"
and "onderdeel" refer to lid 1, whose onderdelen a to f exist; no article,
lid or onderdeel is inserted, so none can collide. "De inspecteur" is the
word used in art. 1.2 lid 5, 8 and 10. The words "de oudste" and "het eerste onderdeel" are new
(they do not occur in art. 1.2 lid 3; "als partner wordt aangemerkt" and "de
inspecteur" do occur in art. 1.2 and keep their meaning). Lint result: pass.

## Second reading

After Green, the quotes of this write-up and of the `.v` files were compared,
whitespace-normalised, with the text of the latest consolidation (BWBR0011353
2026-02-21_0, freshly downloaded): art. 1.2, all leden, byte-identical to the
copy in `sources/` after normalisation; lid 3 and lid 1 quotes verbatim. The
text of Stb. 2009, 611 art. III A and art. XIX and XVI, and of Stb. 2010, 873
art. I A, was read in the Staatsblad XML. Wmo 2015 and Jeugdwet XML were read
for the lid 7 and lid 4 c checks. The lint anchors were run on both versions.

Labels: the Rocq theorems are **proved in Rocq** (relative to the encoding);
the statute quotes, the lint, the attribution to Stb. 2009, 611 and the
persistence of the text 2011 to 2026 (yearly sample) are **second reading**;
that the Belastingdienst or a court fills the gap in practice, the Awir
parallel and the A -> B, B -> C asymmetry are **reading**.

## Refactor

Statements unchanged: `make statements-diff BASE=<Green commit>` and
`BASE=74bcbf0` report every existing statement unchanged.

* `PartnerRangorde.v`: the frame of lid 3 is one definition with the
  tie-break as a parameter (`lid3_met`); `gekozen` is the instance with the
  text's "eerstgenoemde categorie". Two lemmas that held for both rules
  (`lid3_met_5a`, `lid3_met_hoogstens_een_kandidaat`) are proved once.
* `PartnerRangordeWijziging.v`: `gekozen_nieuw` is the instance with
  `kies_nieuw`; `nieuw_5a_gaat_voor` and
  `nieuw_gelijk_bij_hoogstens_een_kandidaat` now follow from the shared
  lemmas (no duplicate case analysis).
* Naming: the types of the Red file are `Kandidaat` and `OnderdeelNr`, not
  `Persoon` and `Onderdeel`: those collide with `Persoon` of the cycle-6 file
  and the constructor `Onderdeel` of cycle 7, and since `statements.sh` imports
  every module, older statements would print with qualified names and
  `statements-diff` would fail (found by running it on a first draft; no
  older statement changed).
* `docs/cycles/README.md` and the root `README.md` list the cycle.

## Not checked

Parliamentary history (the memorie van toelichting of the Fiscale
vereenvoudigingswet 2010, Kamerstukken 32 130 or whichever dossier it is, on
what "eerstgenoemde categorie" was meant to settle) and case law were not
read, nor Belastingdienst practice (handleiding, Besluit partnerbegrip) on how
several candidates are resolved; it is possible that a published rule fills
the gap. Art. 3 Awir was read only in the Staatsblad text of 2009, not in its
current consolidation. The year mechanics (lid 2, lid 4) and the effect on
specific articles (8.14a, 8.9) were not modelled. Of the 733 BWB versions only
the first of each year was compared.

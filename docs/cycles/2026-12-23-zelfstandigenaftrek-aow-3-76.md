# Cycle 18 (2026-12-23): art. 3.76 lid 4 Wet IB 2001 halves a lid 2 amount that does not exist at AOW age

Base: stacked on PR #21 (`cycle/2026-12-22-meewerkaftrek-3-78`), itself stacked on #19, #18, #17.

## Defect in plain language

The zelfstandigenaftrek for an entrepreneur who has reached the AOW age is,
by art. 3.76 lid 4, "50% of the amount of the zelfstandigenaftrek according
to lid 2 and lid 3". But lid 2 gives the zelfstandigenaftrek its amount
(€ 1.200) only *if the entrepreneur has not yet reached* that age. Lid 2 and
lid 4 have exactly opposite conditions, so for every entrepreneur to whom
lid 4 applies, lid 2 states no amount, and lid 4 halves nothing. Read
strictly, the deduction "geldt" (lid 1) but has no amount; the
ondernemersaftrek (art. 3.74) and the MKB-winstvrijstelling (art. 3.79a)
inherit that gap, as in cycles 15 and 17. Read widely ("the € 1.200 printed
in lid 2, whatever its condition"), it is € 600. The text does not choose.

Defect class: **reference** (a cross-reference to an amount whose own
condition excludes the case).

## Statute (BWBR0011353, consolidation 2026-01-01_1; same text 2026-01-01_0)

> **Art. 3.76 lid 1.** De zelfstandigenaftrek geldt voor de ondernemer die aan het urencriterium voldoet.

> **Art. 3.76 lid 2.** Indien de ondernemer bij het begin van het kalenderjaar de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, nog niet heeft bereikt, bedraagt de zelfstandigenaftrek € 1.200.

> **Art. 3.76 lid 3.** Indien de ondernemer in een of meer van de vijf voorafgaande kalenderjaren geen ondernemer was en bij hem in die periode niet meer dan tweemaal zelfstandigenaftrek is toegepast, wordt de zelfstandigenaftrek verhoogd met € 2123.

> **Art. 3.76 lid 4.** Indien de ondernemer bij het begin van het kalenderjaar de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, heeft bereikt, bedraagt de zelfstandigenaftrek 50% van het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid.

> **Art. 3.76 lid 5.** In afwijking in zoverre van het tweede en vierde lid bedraagt het bedrag van de zelfstandigenaftrek niet meer dan het bedrag van de winst.

Version history: `sources/IB2001_art3.76_zelfstandigenaftrek_aow_2002-2026.txt`.

## The QEX (`theories/ZelfstandigenaftrekAow.v`)

Gerrit, 2026: has reached the AOW age before 1 January, 1300 hours
(urencriterium), not a starter, winst € 30.000.

* `zsa_qex_strikt`: strict reading, no amount (`None`).
* `zsa_qex_starter_strikt`: same for an AOW-age starter.
* `zsa_qex_ruim`: wide reading, € 600; starter € 1.661,50 (half of € 3.323).
* `zsa_qex_jonger`: the same facts below the AOW age: € 1.200.
* `zsa_qex_lezingen`: the two readings disagree on Gerrit.
* `zsa_gap`: under the strict reading, *every* entrepreneur who meets the urencriterium and has reached the AOW age gets no amount.
* `zsa_lezingen_eens_onder_aow`: below the AOW age the readings coincide.

Abstractions: urencriterium, the AOW-age test and the lid 3 starter test
(with the art. 14c Vpb exception) are input booleans; winst is cents; 50%
truncates on cents; the lid 5 cap is modelled, the niet-gerealiseerde
zelfstandigenaftrek (lid 5 third and fourth sentence, lid 6-9) is not.

## Amending act

Per the BWB consolidations: lid 4 and the age condition of lid 2 first
appear in 2007-01-01_0, bron **Stb. 2006, 682** (in werking 2007-01-01).
The 2008-01-01_0 consolidation prints lid 2 without the condition (lid 4
unchanged) and 2009-01-01_0 has it again; whether that is a consolidation
artefact was not determined. Later acts changed the amount and the age
wording (Stb. 2011, 639, flat amount, 2012; Stb. 2012, 669, "pensioengerechtigde
leeftijd", 2013; Stb. 2019, 510, 2020, 540 and 2022, 532, amount reductions) but
never lid 4's reference. The text of Stb. 2006, 682 itself was not
opened (the fetch of stb-2006-682.xml returned an empty body); the
attribution is from the BWB bron metadata.

## Proposed amendment (suggested wetswijziging)

> Artikel 3.76, vierde lid, van de Wet inkomstenbelasting 2001 wordt als volgt gewijzigd:
> "het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid" wordt vervangen door "het in het tweede lid vermelde bedrag, vermeerderd met de verhoging, bedoeld in het derde lid".

Effect (`theories/ZelfstandigenaftrekAowWijziging.v`, proved in Rocq):

* `zsa_nieuw_qex`: Gerrit € 600; the AOW-age starter € 1.661,50.
* `zsa_nieuw_totaal`: every entrepreneur gets an amount.
* `zsa_nieuw_gelijk_onder_aow`, `zsa_nieuw_gelijk_zonder_urencrit`: unchanged below the AOW age and without the urencriterium.
* `zsa_nieuw_gelijk_ruim`: equal everywhere to the wide reading of the current text, i.e. the amendment writes the (presumed) practice into the statute; it is not a policy change.
* `zsa_nieuw_aow`: at AOW age exactly lid 5 applied to half of € 1.200 plus the verhoging.

Alternative, not chosen: drop "nog niet heeft bereikt" from lid 2 and make
lid 4 an "in afwijking van" rule; larger change, same result.

Lint (`make lint`, `docs/cycles/lint.tsv`, against sources/BWBR0011353_2026-01-01_1.xml): **OK, 5/5**.
art. 3.76 lid 4: replaced words "50% van het bedrag van de zelfstandigenaftrek volgens het tweede en derde lid" verbatim, once;
lid 2 (cited "vermelde bedrag": "nog niet heeft bereikt, bedraagt de zelfstandigenaftrek € 1.200") exists, verbatim;
lid 3 (cited "verhoging": "wordt de zelfstandigenaftrek verhoogd met € 2123") exists, verbatim;
lid 5's cross-reference "In afwijking in zoverre van het tweede en vierde lid" still points at the two amount rules;
art. 3.74 onderdeel a ("de zelfstandigenaftrek") unchanged. No onderdeel inserted.

## Refactor

Three reading-independent lemmas on the parametrised rule in
ZelfstandigenaftrekAow.v: zsa_aftrek_met_onder_aow (lid 4's reading is
irrelevant below the AOW age), zsa_aftrek_met_zonder_urencrit (and without
the urencriterium), zsa_aftrek_met_totaal (the rule is total whenever the
reading gives lid 4 an amount). zsa_lezingen_eens_onder_aow and the Green
proofs zsa_nieuw_totaal, zsa_nieuw_gelijk_onder_aow and
zsa_nieuw_gelijk_zonder_urencrit now go through them instead of unfolding.
No statement changed: make statements-diff BASE=6324a06 (Green) reports all
882 statements unchanged (885 now); against the PR base c26085c all 868
unchanged. Audit 885/885 and 539/539 closed; check-admits clean; lint OK.

## Provenance

* proved in Rocq: the QEX in both readings, the general gap, agreement below AOW age; the fix (QEX resolved, totality, unchanged elsewhere, equal to the wide reading).
* second reading: statute quotes of lid 1-5 checked verbatim against the 2026-01-01_1 XML (`make quotes`); version table regenerated from the 25 consolidations; amendment lint (`make lint`) OK.
* reading: that practice (and the Belastingdienst) applies the wide reading (€ 600); the attribution to Stb. 2006, 682.
* Not checked: parliamentary history (MvT to Stb. 2006, 682), case law, Belastingdienst practice.

# Cycle 12 (2026-12-17): art. 3.47 lid 3 onderdeel b Wet IB 2001 claws back the KIA and the EIA/MIA as one, although art. 3.45 excludes them separately

Stacked on PR #13 (cycle 11, branch `cycle/2026-12-16-desinvestering-bosbedrijf`),
itself stacked on #12, #11, #10 and #9. At the start of this cycle PRs #9 to
#13 were open and unmerged (checked with `gh pr list`; #1 to #8 are merged), so
this PR is stacked on the newest, #13; base commit `9ea7c54`. Yesterday's PR
(#13) is **not merged**.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository are taken (column III, cycle 3; arbeidskorting window, cycle 4).
(2) Vacuous provisions: none new found; art. 3.47 to 3.54 were read for this
(art. 3.54 lid 9, 10 and 13 on overheidsingrijpen can each trigger; art. 3.48 to
3.50 are empty, vervallen). (3) Conflicts next to the covered area: yesterday's
cycle modelled art. 3.47 lid 3 and noted that onderdeel b "is read
disjunctively; no scenario involves it". Today's cycle reads onderdeel b
against art. 3.40, 3.45 lid 2 and 4 and 3.47 lid 1. That gave the defect.
Other candidates looked at and not taken: art. 3.43 lid 2 (the reverse
change of destination as an investment exists only for onder 2°, the mirror
of cycle 11, a policy question); the 2011 version of art. 3.47 lid 3 b, which
for a year pointed at the wrong lid of art. 3.45 (repaired with retroactive
effect by Stb. 2011, 562, so no defect in force).

## Read: the defect in plain language

The investeringsaftrek has three kinds (art. 3.40): kleinschaligheids- (KIA),
energie- (EIA) and milieu-investeringsaftrek (MIA). They can be combined on one
asset: a heat pump of € 50.000 gets 28% KIA and 40% EIA. Art. 3.45 excludes
assets that are leased out, but differently per kind:

* lid 2 a: an asset meant mainly to be put at the disposal of third parties
  ("ter beschikking [...] aan derden") gets **no KIA**; EIA and MIA stay;
* lid 4 a: an asset meant mainly to be put at the disposal of non-residents
  (or of an enterprise with double-taxation relief) gets **no EIA and no MIA**.

If, within five years, the asset's destination changes to one of these,
art. 3.47 lid 3 b treats that as a vervreemding, and lid 1 adds to the profit
"een gelijk percentage als [...] als investeringsaftrek in aanmerking is
genomen" of the value: one percentage, the sum of all kinds. Lid 3 b names both
exclusions in one breath, joined by "en". Whatever that "en" means, the result
is wrong for a realistic case:

* **read disjunctively** (lid 2 a *or* lid 4 a): Femke leases her heat pump
  (with her building) to a Dutch company. Lid 3 b applies (third party), and
  lid 1 claws back 68%: KIA and EIA, € 27.200 on a value of € 40.000. But had
  she bought it for that lease, she would have kept the EIA (lid 4 a needs a
  non-resident lessee). For an EIA-only asset (Gijs, € 500.000, above the KIA
  ceiling) the whole EIA comes back, € 160.000, although no exclusion of the
  EIA applies.
* **read conjunctively** (lid 2 a *and* lid 4 a, the plain sense of "en"):
  Femke's lease to a Dutch company claws back nothing, not even the KIA, which
  she would not have had for that destination. For a KIA-only tractor leased
  to a Dutch neighbour (Hanna) the KIA is kept in full.
* **any reading**: for Femke's asset, every rule that answers yes or no and
  then applies the one percentage of lid 1 gives € 0 or € 27.200. The answer
  art. 3.45 would give, the KIA part only (28% of € 40.000 = € 11.200), is
  out of reach of lid 1 as written.

Only where both exclusions apply (lease to a Belgian company) do both readings
agree with art. 3.45: everything back.

Defect class: **conflicting rules** (art. 3.47 lid 1 and 3 b against the
per-kind exclusions of art. 3.45 lid 2 and 4; the ambiguous "en" is the
textual symptom, but removing the ambiguity either way does not cure it).

## The statute

Official consolidated text, BWBR0011353, versions 2026-01-01_1 (in
`sources/`) and 2026-02-21_0 (the latest consolidation per the BWB manifest of
2026-12-17; same text for these articles). Extracts, version history and the
amending acts in
[`sources/IB2001_art3.47_lid3b_3.45_lid2_lid4_2001-2026.txt`](../../sources/IB2001_art3.47_lid3b_3.45_lid2_lid4_2001-2026.txt).

> **Art. 3.40.** Indien wordt geïnvesteerd in bedrijfsmiddelen kan door de
> belastingplichtige naast de afschrijvingen een deel van het
> investeringsbedrag aanvullend ten laste van de winst worden gebracht
> (investeringsaftrek). Investeringsaftrek kan de vorm hebben van
> kleinschaligheidsinvesteringsaftrek, van energie-investeringsaftrek en van
> milieu-investeringsaftrek.

> **Art. 3.47 lid 1 and 3.** 1. Indien in een kalenderjaar tegen
> overdrachtsprijzen voor een bedrag van meer dan € 2.900 aan goederen wordt
> vervreemd, wordt van de overdrachtsprijzen een gelijk percentage als ter
> zake van de investering in die goederen als investeringsaftrek in aanmerking
> is genomen, ten bate van de winst over dat jaar gebracht
> (desinvesteringsbijtelling). [...] 3. Met vervreemding wordt gelijkgesteld:
> a. het onttrekken van een goed aan de onderneming; b. het wijzigen van de
> bestemming van een goed zodanig dat dit gaat voldoen aan de omschrijving van
> artikel 3.45, tweede lid, onderdeel a, en vierde lid, onderdeel a, en c. het
> wijzigen van de bestemming van een goed zodanig dat dit gaat voldoen aan de
> omschrijving van artikel 3.45, eerste lid, onderdeel a, onder 2°.

> **Art. 3.45 lid 2 and 4.** 2. Voor de kleinschaligheidsinvesteringsaftrek
> behoren tot de bedrijfsmiddelen mede niet: a. bedrijfsmiddelen die zijn
> bestemd om – direct of indirect – hoofdzakelijk ter beschikking te worden
> gesteld aan derden en [...] 4. Voor de energie-investeringsaftrek en de
> milieu-investeringsaftrek behoren tot de bedrijfsmiddelen mede niet
> bedrijfsmiddelen: a. die zijn bestemd om – direct of indirect –
> hoofdzakelijk ter beschikking te worden gesteld aan: 1°. niet in Nederland
> wonende natuurlijke personen of gevestigde lichamen, of 2°. natuurlijke
> personen of lichamen voor het drijven van een onderneming of een gedeelte
> van een onderneming, op de winst waarvan een regeling ter voorkoming van
> dubbele belasting van toepassing is, of [...]

## Red: the counterexample (`theories/DesinvesteringPerAftrek.v`)

Encoding. The model of cycle 11 (`DesinvesteringBosbedrijf`) is reused: the
facts of the asset before and after an event are inputs (`GoedStand`, with
`st_derden` for lid 2 a and `st_lid4a` for lid 4 a), "gaat voldoen aan de
omschrijving" is "not before, after", lid 3 is a list of onderdelen. Its
`lid3_b` is the disjunctive reading; this file adds the conjunctive one
(`lid3_b_conj`, the asset comes to satisfy lid 2 a and lid 4 a). The aftrek
taken is split by kind (`AftrekPerSoort`: KIA; EIA or MIA), because art. 3.45
excludes by kind; lid 1 as written sees only the sum (`bijtelling_lid1`).
Whether the lessee is a third party or a non-resident, and the ministerial
verklaring of art. 3.42 lid 1, are inputs. Art. 3.45 itself is the table of
cycle 10 (`uitgesloten`), asked through `bm_van`. Abstractions as in cycle 11:
one goed, one event, the € 2.900 of lid 1 applied to that goed, integer
division (exact in all scenarios).

| Theorem | Statement |
|---|---|
| `pa_femke_kia` | Femke's € 50.000 heat pump (2026), own use: KIA € 14.000 (EIA € 20.000 is an input: 40% of art. 3.42 lid 3) |
| `pa_3_45_verhuurd_binnenland` | leased to a Dutch company, art. 3.45 excludes the KIA, not the EIA or MIA |
| `pa_qex_disjunctief` | **QEX**, disjunctive reading: leased in 2027 (value € 40.000): bijtelling € 27.200, EIA part included |
| `pa_qex_conjunctief` | **QEX**, conjunctive reading: bijtelling € 0, KIA part not clawed back |
| `pa_qex_elke_lezing` | **QEX**, every reading (any rule deciding which events count): € 0 or € 27.200, never € 11.200 |
| `pa_gijs_kia_nul`, `pa_gijs_disjunctief` | Gijs: € 500.000, no KIA, EIA € 200.000, leased to a Dutch company: disjunctively € 160.000 back |
| `pa_hanna_conjunctief` | Hanna: KIA-only tractor leased to a Dutch neighbour: conjunctively € 0 |
| `pa_iris_beide_lezingen` | lease to a Belgian company: both kinds excluded, both readings € 27.200 |
| `pa_lezingen_verschillen` | the two readings part on Femke's event |

Assumptions of the QEX, stated: Femke's lease is a change of destination of
the heat pump within the enterprise, not an onttrekking (onderdeel a); the
heat pump is put at the disposal of the lessee together with the building
("direct of indirect"). If a court held the lease an onttrekking, onderdeel a
would claw back everything and the QEX would turn on onderdeel a instead.

## History: which act introduced the wording

* **Stb. 2000, 215** (Wet IB 2001, in werking 2001-01-01), art. 3.47 lid 3 b:
  "artikel 3.45, tweede en derde lid", with lid 2 the KIA exclusion for
  assets leased to third parties and lid 3 the EIA exclusion for assets
  leased to non-residents or relieved enterprises (read in the official HTML
  of Stb. 2000, 215; in the first BWB version, 2002-04-01_0, lid 3 also names
  the milieu-investeringsaftrek, with Stb. 2000, 216 as the BWB bron of the
  article, not read). The structure of the defect (one onderdeel for two
  per-kind exclusions, one percentage in lid 1) is in the original text.
* **Stb. 2009, 609** (Belastingplan 2010, in werking 2010-01-01), art. I J:
  «tweede en derde lid» → «tweede lid, onderdeel a, en derde lid»; the MvT
  calls it "technisch van aard", a follow-up of the rewording of art. 3.45 lid 2
  (then split into a and b).
* **Stb. 2010, 871** (Fiscale verzamelwet 2010), art. I C, inserted a new
  art. 3.45 lid 3 (MIA and personenauto's) and renumbered lid 3 to 4; art. 3.47
  lid 3 b kept "derde lid". **Stb. 2011, 562** (Fiscale verzamelwet 2011),
  art. I K, repaired that ("abusievelijk niet aangepast", MvT) with
  retroactive effect to 2010-12-01 (art. XXVI lid 4).
* **Stb. 2013, 565** (Belastingplan 2014, in werking 2014-01-01), art. I E 1:
  «vierde lid» → «vierde lid, onderdeel a», the current wording.

Each change since 2001 was a technical follow-up to a renumbering of art. 3.45;
none touched the "en" or lid 1. So: the defect dates from the original text,
Stb. 2000, 215; the current wording is from Stb. 2013, 565. Whether it goes
back to art. 11a Wet IB 1964 was not determined.

## Green: the proposed amendment (`theories/DesinvesteringPerAftrekWijziging.v`)

Suggested wetswijziging:

> In artikel 3.47, derde lid, onderdeel b, van de Wet inkomstenbelasting 2001
> wordt «tweede lid, onderdeel a, en vierde lid, onderdeel a» vervangen door:
> tweede lid, onderdeel a, of vierde lid, onderdeel a, met dien verstande dat
> ter zake van deze gelijkstelling voor de toepassing van het eerste lid als
> investeringsaftrek uitsluitend in aanmerking wordt genomen de
> kleinschaligheidsinvesteringsaftrek indien het goed gaat voldoen aan de
> omschrijving van artikel 3.45, tweede lid, onderdeel a, en de
> energie-investeringsaftrek en de milieu-investeringsaftrek indien het goed
> gaat voldoen aan de omschrijving van artikel 3.45, vierde lid, onderdeel a.

Why this form. "of" settles the reading; the "met dien verstande" clause makes
lid 1 take, for this gelijkstelling only, the percentage of the kinds that
art. 3.45 would refuse for the new destination. Onderdelen a and c (and the
onderdeel d proposed in cycle 11) keep the whole percentage: "ter zake van
deze gelijkstelling" ties the restriction to b, so an event that is also an
onttrekking (a) is clawed back in full under a. Lid 1, 2 and 4 are not
touched; the € 2.900 threshold of lid 1 keeps applying to the
overdrachtsprijzen (value) as now. The amendment composes with cycle 11's
amendment of the same onderdeel b («vierde lid, onderdeel a, en» → «vierde lid,
onderdeel a,»): applied in either order, each anchor still occurs exactly once
and the resulting text is the same (checked by script on the official text).

What is proved (relative to the model of the Red file; the facts and the
open-textured notions stay inputs):

| Theorem | Statement |
|---|---|
| `gelijkgesteld_pa_2026` | with a and c, the amended lid 3 catches the same events as the current lid 3 read disjunctively |
| `pn_qex_femke` | **QEX resolved**: Femke's lease to a Dutch company gives € 11.200, the KIA part |
| `pn_gijs_hanna` | single kinds: Gijs (EIA only) € 0, Hanna (KIA only) € 11.200 |
| `pn_iris` | lease to a Belgian company: € 27.200, as now |
| `pn_na_termijn` | after the five years of lid 2: € 0 |
| `pn_zonder_b_gelijk` | for every event outside onderdeel b, the amended rule equals the current one in both readings |
| `pn_a_of_c_gelijk` | where onderdeel a or c applies, equal to the current rule (whole percentage) |
| `pn_beide_gelijk` | where the asset comes under both lid 2 a and lid 4 a, equal to the current rule |
| `pn_niet_meer_dan_disjunctief` | for non-negative aftrek, never more than the current rule read disjunctively |
| `pn_volgt_3_45_vanuit_eigen_gebruik` | from own use, for an asset outside the bosbedrijf and the double-taxation exclusion: the kinds clawed back are exactly those art. 3.45 (cycle 10's table) excludes for the new destination |
| `pn_met_onderdeel_d` | with cycle 11's onderdeel d added: Femke € 11.200, Bert's move into the bosbedrijf € 11.200, Iris € 27.200 |

Names: "gelijk" theorems are conditional on their stated hypothesis;
`pn_volgt_3_45_vanuit_eigen_gebruik` is limited to a change from own use (an
asset that already fell under lid 2 a has had no KIA, a case the model does not
link to the aftrek taken). Nothing is claimed about practice. Not proved: that
the amended rule is at least the conjunctive reading in every case (it is not:
from a domestic lease to a foreign lease, the conjunctive reading claws back
everything, the amended rule the EIA/MIA part; the KIA was already refused for
the domestic lease, so in practice there is none to claw back).

### Lint (against the BWB XML, `make lint`, lines `2026-12-17` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml` and against a fresh
download of 2026-02-21_0 (the latest consolidation). Result: **all pass**.

* art. 3.47 lid 3: «tweede lid, onderdeel a, en vierde lid, onderdeel a» occurs
  exactly once, in onderdeel b (which exists);
* art. 3.47 lid 1 (the "eerste lid" of the amendment): «een gelijk percentage
  als ter zake van de investering in die goederen als investeringsaftrek in
  aanmerking is genomen» exists verbatim;
* cited art. 3.45, tweede lid, onderdeel a exists («hoofdzakelijk ter beschikking
  te worden gesteld aan derden»), and art. 3.45, vierde lid, onderdeel a exists
  («hoofdzakelijk ter beschikking te worden gesteld aan:»);
* the names of the kinds are those of art. 3.40 («kleinschaligheidsinvesteringsaftrek,
  van energie-investeringsaftrek en van milieu-investeringsaftrek»);
* art. 3.47 lid 7 («het derde lid, onderdeel c, of het zesde lid») is not
  affected: the amendment changes no lettering.
* cross-references point where intended: "tweede lid, onderdeel a" is the KIA
  exclusion for assets leased to third parties (not lid 2 b, the € 450 limit),
  "vierde lid, onderdeel a" the EIA/MIA exclusion for assets leased to
  non-residents or relieved enterprises (not lid 4 b, the € 2.500 limit).

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=<Green commit c1b775a>`, `BASE=<Red commit bb5307b>` and `BASE=9ea7c54`,
the base of this PR: every statement unchanged, 660 / 649 / 639 statements):

* **Lid 1 as lemmas.** Three generic lemmas on the bijtelling of art. 3.47
  lid 1, 2 and 4 in `DesinvesteringBosbedrijf.v`, where `bijtelling` is
  defined: `bijtelling_alles_of_niets` (for a given event the bijtelling is
  nothing or the whole share: the core of today's defect, now a lemma the
  Red QEX `pa_qex_elke_lezing` is proved from instead of by unfolding),
  `bijtelling_regel_ext` (the bijtelling depends on the rule only through its
  verdict on the event) and `bijtelling_mono_aftrek` (more aftrek, no less
  bijtelling).
* **The Green proofs through structure.** `bijtelling_pa_formule` (the amended
  rule is the current bijtelling with the per-kind aftrek),
  `aftrek_per_soort_totaal` (where a or c, or both exclusions, apply: the
  whole aftrek), `aftrek_per_soort_le` (never more than the whole) and
  `lid3_b_conj_le` (outside onderdeel b the conjunctive reading does not catch
  the event either). `pn_a_of_c_gelijk`, `pn_beide_gelijk`,
  `pn_niet_meer_dan_disjunctief` and `pn_zonder_b_gelijk` are now short
  proofs from these lemmas instead of case splits over the whole definition.
* **Name guard.** `scripts/unique-names.sh`, run by `make audit` (so in CI),
  fails if two modules of `_CoqProject` declare the same top-level name
  (definitions, theorems, records, their constructors and fields). This is the
  trap cycle 11 fell into before its first push: `scripts/statements.sh`
  prints names unqualified, so a later module that shadows a name makes
  statements-diff report other modules' statements as changed. The eight
  names already declared twice (`Casus`, `mkCasus`, `casus_wf`, `G`, `P`,
  `beeld`, `gdec`, `pdec`, in case and example files) are grandfathered in
  `scripts/unique-names.allow`. Tested both ways: passes on the tree (1274
  names), fails on a copy with a duplicate `bm_van`.

* **Checks.** Build, `make check-admits`, `make audit` (398 headline, 667
  overall, all closed; unique names pass), `make lint` and `make quotes` on
  this write-up pass. Compile time of the two new files is under a second.

## Second reading

A separate re-read on 2026-12-17 against freshly downloaded official texts
(BWBR0011353 2026-02-21_0, the latest consolidation; Stb. 2009, 609, 2010,
871, 2011, 562, 2013, 565 XML and Stb. 2000, 215 HTML from
zoek.officielebekendmakingen.nl):

* the statute quotes of this write-up: verbatim (`make quotes`, 5 of 5
  fragments, against both the copy in `sources/` and 2026-02-21_0);
* the lint of the amendment against 2026-02-21_0: all pass;
* Stb. 2000, 215: «gaat voldoen aan de omschrijving van artikel 3.45, tweede en
  derde lid», with lid 2 (KIA, derden) and lid 3 (EIA, non-residents):
  confirmed;
* Stb. 2009, 609 art. I J, Stb. 2010, 871 art. I C, Stb. 2011, 562 art. I K
  and art. XXVI lid 4 (retroactive to 2010-12-01), Stb. 2013, 565 art. I E 1:
  each wijzigingsopdracht confirmed verbatim.

Not re-checked by a second reading: the BWB version history (one pass over the
locally held versions), the claim that KIA and EIA are combined on one asset in
practice, and the reading that the "en" is a list habit.

## Provenance of the findings

* **proved in Rocq**: the QEX in both readings and for every reading
  (`pa_qex_elke_lezing`), the single-kind cases, the agreement where both
  exclusions apply; the fix (QEX resolved, unchanged outside onderdeel b and
  where a, c or both exclusions apply, never above the disjunctive reading,
  per kind as art. 3.45 from own use, composes with cycle 11), relative to the
  model above.
* **second reading**: statute quotes, the lint against the latest
  consolidation, the five wijzigingsopdrachten and the original text (see
  above).
* **reading**: the composition with cycle 11's amendment (one script run).
* **reading**: that KIA and EIA are combined on one asset in practice; that
  art. 3.47 lid 1 "investeringsaftrek" means the sum of the kinds (art. 3.40);
  the version history; that the "en" is a drafting habit for a list of
  references rather than a deliberate conjunction.

## Not checked

Parliamentary history: only the two MvT passages above and one passage of the
MvT Belastingplan 2010 on how the "gelijke percentage" of lid 1 is computed for
the KIA ("de genoten KIA [...] te delen door het totale bedrag aan investeringen
van dat kalenderjaar waarover de KIA is toegepast"), which speaks of the KIA
only and says nothing about a combination with EIA. Not read: Kamerstukken 26
727 (Wet IB 2001), art. 11a Wet IB 1964, the Belastingplan 2014 MvT beyond the
renumbering. No case law, Belastingdienst practice or literature was searched.
No claim is made about how a court would decide the QEX today.

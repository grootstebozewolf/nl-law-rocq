# Cycle 7 (2026-12-12): the extension of partnership after admission to a care home refers to "dat onderdeel", and no onderdeel has the inschrijving (art. 1.2 lid 5 with lid 1 Wet IB 2001)

Stacked on PR #8 (cycle 6, branch
`cycle/2026-12-11-jonggehandicapten-ouderenkorting`), itself stacked on #7,
#6, #5 and #4. At the start of this cycle PRs #4 to #8 were open and
unmerged (checked with `gh pr list`), so this PR is stacked on the newest, #8;
base commit `d4a4101`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository (column III, cycle 3; the arbeidskorting window, cycle 4) were
taken in earlier cycles; nothing else known in the repository was open.
(2) Vacuous provisions: this cycle read the rest of afdeling 8.2 (art. 8.1 to
8.19: 8.2 to 8.9, 8.11, 8.14a, 8.16a to 8.19, plus art. 2.10, 2.10a, 2.12 and
AOW art. 7, 7a, 9 for the cross-references of art. 8.17 and 8.18). Nothing
qualified there: the references of art. 8.2, 8.7, 8.18 (to AOW art. 9 lid 1
onderdeel a and art. 7 lid 1 onderdeel b) and 8.17 (to AOW art. 7a lid 1)
exist and mean what they should; the arbeidskorting reaches its € 5.685 at
about € 45.588 and starts to fall at € 45.592 (a flat stretch, harmless); the
AHK is nihil from € 78.423,09 (already noted in cycle 6). Reading art. 8.14a
lid 5, which points at art. 1.2, then led to (3) a reference defect next to
the covered area: art. 1.2 lid 5.

Statute text: Wet IB 2001 (BWBR0011353), official XML 2026-01-01_1 in
`sources/`, re-checked against the latest consolidation 2026-02-21_0 (art. 1.2
byte-identical after normalisation). History: the first BWB version of every
year 2002 to 2026 (25 versions) and every version of 2010-01-01 to 2011-01-01
of BWBR0011353, and the Staatsblad texts Stb. 2010, 873 and Stb. 2009, 611
(repository.overheid.nl). Extract:
`sources/IB2001_art1.2_lid5_partner_2011-2026.txt` (new).

## Read: the defect in plain language

Two people who are not married can still be each other's "partner" for the
Wet IB 2001 (it matters for, among others, the heffingskortingen and the
combinatiekorting of art. 8.14a). Art. 1.2 lid 1 makes them partners if they
are registered at the same address in the basisregistratie personen and one
of the situations a to f applies (a child was born from their relationship,
they own a home together, ...). Lid 5, added in 2011, says that such partners
stay partners if the registration at the same address ends because one of
them is admitted to a nursing or care home, for medical reasons or age, as
long as no third person becomes a partner and neither of them gives notice.
A sensible rule.

But lid 5 says they stay partners after "de **in dat onderdeel** bedoelde
inschrijving" ends. The registration at the same address is not in an onderdeel
of lid 1: it is in the **aanhef** of lid 1 ("degene die op hetzelfde woonadres
[...] staat ingeschreven [...] en: a. [...]"). The onderdelen a to d say nothing
of any registration; onderdeel e (from 2012) mentions the registration of a
**child** ("een minderjarig kind [...] staat ingeschreven"), which does not
end when a partner is admitted to a care home; onderdeel f (partner the year
before) none. Mechanical check (a script over the XML text of lid 1): the word
"ingeschreven" occurs in lid 1 exactly twice, once in the aanhef, once in
onderdeel e (the child). So the phrase has no referent, and read as written
the first sentence of lid 5 can never be satisfied: an unmarried couple that is a partner only by art. 1.2 loses partner status when one of them moves to a
care home, exactly the case lid 5 was written for. In practice a court or the
Belastingdienst will certainly read "dat onderdeel" as "dat lid" (purposive
reading); the text still says something else, and a rule meant to protect
people in a vulnerable situation should not hinge on that.

QEX (Red): two unmarried people, partners by art. 1.2 lid 1 only (not by art.
5a AWR), one admitted to a verpleeghuis for medical reasons, their
registration at the same address ends because of it, no third partner, no
notification: every condition of lid 5 is met, and the partnership ends.

Defect class: **reference** (a cross-reference to an onderdeel that does not
contain what it is said to contain), with the effect of a **vacuous
condition** (the extension can never trigger as written). Provenance: the
Rocq statements are **proved in Rocq** relative to an encoding of what each
part of lid 1 mentions (a reading, see below); the quotes are **second
reading**; that a court would in practice read "lid" is **reading** and not
checked.

## Statute

Art. 1.2 lid 1 (2026): "In aanvulling op artikel 5a van de Algemene wet
inzake rijksbelastingen wordt voor de toepassing van deze wet en de daarop
berustende bepalingen onder partner mede verstaan degene die op hetzelfde
woonadres als de belastingplichtige staat ingeschreven in de basisregistratie
personen en: a. uit wiens relatie met de belastingplichtige een kind is
geboren; [...] e. die evenals de belastingplichtige meerderjarig is, waarbij
op dat woonadres tevens een minderjarig kind van ten minste een van beiden
staat ingeschreven, behoudens [...]; of f. die in het aan het kalenderjaar
voorafgaande kalenderjaar reeds partner van de belastingplichtige was."

Art. 1.2 lid 5 (2026): "Personen die partners waren op grond van het eerste
lid, blijven als partners aangemerkt nadat de in dat onderdeel bedoelde
inschrijving op hetzelfde woonadres niet langer mogelijk is als gevolg van
opname in een verpleeghuis of verzorgingshuis vanwege medische redenen of
ouderdom van een van hen, zolang na het einde van die inschrijving op hetzelfde
woonadres ten aanzien van geen van beiden een derde persoon als partner wordt
aangemerkt. De eerste volzin vindt geen toepassing meer indien één van beiden
door middel van een schriftelijke kennisgeving aan de inspecteur laat weten
dat zij niet langer als partners willen worden aangemerkt. [...]"

## QEX

`theories/PartnerOpname.v` (Red). Encoding: lid 1 as a table of its parts
(aanhef, onderdelen 1 to 6) with the inschrijving each mentions and of whom
(partner or child); lid 5 as a function of the referents found and of five
facts (opname, medical reason or age, the inschrijving ended by the opname, no
third partner, no notification) plus art. 5a AWR as an untouched input.
"Vanwege medische redenen of ouderdom" and "verpleeghuis of verzorgingshuis"
are open-textured and stay inputs.

* `geen_referent_2011`, `geen_referent_2026` (proved in Rocq): no onderdeel of
  lid 1 mentions the partner's inschrijving, in the 2011 and the 2026 text.
* `lid5_nooit_2011`, `lid5_nooit_2026` (proved in Rocq): for every fact
  pattern, lid 5 as written lets nobody remain a partner (vacuity).
* `qex_partnerschap_eindigt_2011`, `qex_partnerschap_eindigt_2026` (proved in
  Rocq): the case above, partnership ends.
* `lid5_laat_5a_awr_ongemoeid_2026` (proved in Rocq): as written, the answer
  is always that of art. 5a AWR alone.
* `referent_wijd_2011`, `qex_wijd_2011`, `referent_wijd_2026`,
  `wijd_2026_zou_helpen` (proved in Rocq): under the wide reading in which any
  inschrijving may be "bedoeld", 2011 still has no referent; in 2026 onderdeel
  e would be the referent and the QEX would fail to be a counterexample. So the
  defect depends on reading "bedoelde inschrijving" as the partner's, as lid 5
  itself does ("van een van hen", "ten aanzien van geen van beiden"); the
  wide reading makes the extension depend on whether a minor child happens to
  be registered, which is not what lid 5 describes. This dependence is the
  weak point of the QEX and is stated, not hidden.

Abstractions: the table of what lid 1 mentions is a reading of the official
text (Rocq does not check it against the XML; the mechanical count of
"ingeschreven" and the lint do). The partnership mechanics of lid 2 to 4
(six months, year, one partner at a time) are not modelled.

## Amending act behind the wording

Lid 5 was added by **Stb. 2010, 873** (Wet van 23 december 2010, Overige
fiscale maatregelen 2011; signed 2010-12-23, published 2010-12-29, dossier
32 505), art. I onderdeel A: "Aan artikel 1.2 worden twee leden toegevoegd,
luidende: 5. Personen die partners waren op grond van het eerste lid, blijven
als partners aangemerkt nadat de in dat onderdeel bedoelde inschrijving [...]"
(the same words as today), in werking 2011-01-01 (BWB metadata of art. 1.2,
version 2011-01-01_5, which lists both acts). The act that created the
structure lid 5 points into is **Stb. 2009, 611** (Wet van 23 december 2009,
Overige fiscale maatregelen 2010, dossier 32 130), art. III onderdeel A,
which gave art. 1.2 the new text with the registration in the aanhef and
onderdelen a to d, in werking 2011-01-01 as well. Both enter into force on the
same day, which suggests (reading, not verified) that lid 5 was drafted
against a text of lid 1 in which the registration stood in an onderdeel. The
wording is unchanged in all 25 yearly versions 2011 to 2026 sampled (not every
one of the 733 BWB versions); the 2011-01-01 version is the first with lid 5.
Why the draft said "onderdeel" is not known (see Not checked).

## Proposed amendment (suggested wetswijziging)

> **Artikel [..]** In artikel 1.2, vijfde lid, eerste volzin, van de Wet
> inkomstenbelasting 2001 wordt «in dat onderdeel» vervangen door: in dat lid.

"Dat lid" is the last lid mentioned in the sentence: "het eerste lid". Two
words, no new provision, no renumbering, no change in effect on any case
where lid 5 is currently applied in practice by a purposive reading; the
amendment writes down what the sentence needs to mean anything.

`theories/PartnerOpnameWijziging.v` (Green):

* `nieuw_referent_2011`, `nieuw_referent_2026` (proved in Rocq): the amended
  reference finds the aanhef.
* `nieuw_qex_2011`, `nieuw_qex_2026` (proved in Rocq): the QEX is resolved.
* `nieuw_is_5a_of_voorwaarden` (proved in Rocq): the amended rule is exactly
  art. 5a AWR, or the five conditions of lid 5; nothing more.
* `nieuw_behoud_voorwaarde_faalt`, `nieuw_behoud_5a_awr` (proved in Rocq):
  unchanged wherever a condition of lid 5 fails, and for art. 5a partners.
* `nieuw_niet_minder` (proved in Rocq): in any table of lid 1, whatever the
  current text keeps as partners, the amended text keeps too.

No Axiom, Parameter, Admitted, admit or give_up.

### Lint against the BWB XML

`make lint`, targets in `docs/cycles/lint.tsv` (cycle 2026-12-12), on
BWBR0011353 2026-01-01_1 and, by the same script, on 2026-02-21_0:

| Target | Exists | Anchor | Result |
|---|---|---|---|
| IB art. 1.2 lid 5 | yes (lid 5 exists; art. 1.2 has leden 1 to 8) | "in dat onderdeel" (the words replaced) verbatim, once | pass |
| IB art. 1.2 lid 5 | yes | "Personen die partners waren op grond van het eerste lid" verbatim, once (the antecedent "het eerste lid" of "dat lid") | pass |
| IB art. 1.2 lid 1 | yes | "op hetzelfde woonadres als de belastingplichtige staat ingeschreven in de basisregistratie personen" verbatim, once (the inschrijving that "dat lid" now points at) | pass |

Cross-references: the amendment cites art. 1.2 lid 5 only; no article, lid or
onderdeel is inserted, so none can collide. "Dat lid" refers to "het eerste
lid" of the same sentence, whose aanhef holds the inschrijving, the one that
"hetzelfde woonadres" in lid 5 refers back to. The quote "in dat onderdeel
bedoelde inschrijving" occurs once in art. 1.2; other "in dat onderdeel
bedoelde" phrases in the Wet IB 2001 (e.g. art. 3.119a) are in other
articles and have onderdelen to point at; none is touched. Lint result: pass.

## Second reading

After Green, the quotes of this write-up and of the `.v` files were compared,
whitespace-normalised, with the text of the latest consolidation (BWBR0011353
2026-02-21_0, freshly downloaded, not the copy in `sources/`): art. 1.2 lid 1
aanhef, onderdelen e and f, lid 5 both sentences: verbatim. The lint anchors
were re-run on 2026-02-21_0: same result. The text of Stb. 2010, 873 art. I
A and of Stb. 2009, 611 art. III A and IV was read in the Staatsblad XML. The
count of "ingeschreven" in lid 1 (two) was made by script.

Labels: the Rocq theorems are **proved in Rocq** (relative to the table of lid
1); the statute quotes, the lint, the attributions to Stb. 2010, 873 and Stb.
2009, 611 are **second reading**; that "dat onderdeel" was meant as "dat lid"
and that practice reads it so, and the drafting history (lid 5 written against
a different draft of lid 1), are **reading**.

## Refactor

Statements unchanged: `make statements-diff BASE=<Green commit>` reports every
statement of the Green commit unchanged (556 of 556), and likewise against the
base `d4a4101`.

* `PartnerOpname.v`: the conditions of lid 5 are one definition with the
  referents as a parameter (`lid5_met`); `lid5_letterlijk` is the instance
  with the referents found among the onderdelen.
* `PartnerOpnameWijziging.v`: `lid5_nieuw` is the instance with the referents
  found among all parts of lid 1; the proof of `nieuw_niet_minder` and
  `nieuw_behoud_voorwaarde_faalt` unfold the one shared definition.
* `docs/cycles/README.md` and the root `README.md` list the cycle.

## Not checked

Parliamentary history (the memorie van toelichting and the amendments to
Kamerstukken 32 505, which would show why lid 5 says "onderdeel") and case law
were not read, nor Belastingdienst practice (handleiding, Besluit partner) on
how lid 5 is applied; it is possible that a court has already read "onderdeel"
as "lid". The Wet LB 1964 and the AWR (art. 5a) were not read for a parallel
rule. Of the 733 BWB versions only the first of each year was compared for the
persistence of the wording, plus all versions 2010-01-01 to 2011-01-01. The
effects of losing partner status on specific articles (art. 8.9, 8.14a, 3.x)
were not modelled; the QEX stops at the partner status itself. Art. 1.2 lid 7
(care-home exception for onderdeel e partners) was read but not related to
lid 5.

# Cycle 11 (2026-12-16): art. 3.47 lid 3 Wet IB 2001 claws back the investeringsaftrek when an asset moves abroad, but not when it moves into the exempt bosbedrijf

Stacked on PR #12 (cycle 10, branch `cycle/2026-12-15-investeringsaftrek-10-10-verwijzing`),
itself stacked on #11, #10 and #9. At the start of this cycle PRs #9 to #12 were
open and unmerged (checked with `gh pr list`; #1 to #8 are merged), so this PR
is stacked on the newest, #12; base commit `dd0d277`. Yesterday's PR (#12, the
art. 10.10 / 3.45 lid 1 onderdeel a onder 2° cross-reference) is **not merged**.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository are taken (column III, cycle 3; arbeidskorting window, cycle 4)
or are not defects of the statute (finding 1 is policy, finding 4 is a
difference with a Belastingdienst table). (2) Vacuous provisions: none new found.
A script listed every internal reference "artikel X, n-de lid, onderdeel y"
in the Wet IB 2001 (2026-01-01_1) whose lid or onderdeel does not exist, and
every reference from the Wet IB 2001 to the Wet LB 1964, the AWR, the AOW and
the Wfsv (and back from the Wet LB and the Wfsv) whose article, lid or
onderdeel does not exist: apart from false positives of the script (lists of
references, references to other acts) it found nothing. Read without a
finding: art. 8.1, 8.2, 8.3 to 8.11, 8.14a, 8.16a, 8.17, 8.18 (with art. 7, 7a
and 9 AOW), 8.19, 2.10, 3.40 to 3.46, and the KIA table of art. 3.41 lid 2 (its
last band ends at € 0,96 instead of € 0: 20.072 − 7,56% × 265.490; a 96-cent
rounding step of the kind already logged in cycles 3 and 4, so not taken).
(3) Conflicts next to the covered area: art. 3.47 (desinvesteringsbijtelling),
the counterpart of the investeringsaftrek of cycle 10, read against art. 3.45
lid 1 onderdeel a and art. 3.11 gave the defect of this cycle.

## Read: the defect in plain language

The investeringsaftrek (KIA, EIA, MIA) is refused for an asset whose yield is
not taxed in the Netherlands. Art. 3.45 lid 1 onderdeel a names two such cases
side by side: onder 1°, an asset used mainly in a bosbedrijf whose voordelen
are outside the winst (art. 3.11 lid 1, unless the ondernemer asked to have
them taxed, lid 2); onder 2°, an asset used mainly for an enterprise (or part)
whose profit is relieved under a regeling ter voorkoming van dubbele belasting
(in practice: a foreign vaste inrichting).

The exclusion looks at the destination when the investment is made. If the
destination changes within five years, art. 3.47 lid 3 treats some changes as
a vervreemding, so that the aftrek is clawed back (desinvesteringsbijtelling,
the same percentage of the waarde in het economische verkeer). Onderdeel c
does that for a change "zodanig dat dit gaat voldoen aan de omschrijving van
artikel 3.45, eerste lid, onderdeel a, onder 2°". Nothing in lid 3 does it for
onder 1°, the bosbedrijf. So:

* a tractor bought for akkerbouw (KIA € 14.000 on € 50.000) and moved a year
  later into the exempt bosbedrijf of the same enterprise keeps the whole
  € 14.000, although its yield is now untaxed;
* the same tractor moved to a vaste inrichting in Germany gives a bijtelling of
  € 11.200 (28% of a value of € 40.000);
* the same tractor bought for the bosbedrijf would have had no KIA at all.

The same happens without any change of use: an ondernemer whose bosbedrijf is
taxed on request (art. 3.11 lid 2) invests, gets the aftrek (the "tenzij" of
onder 1°), and ends the request after the ten-year minimum; the voordelen are
exempt again, the asset now falls under onder 1°, and no provision claws back
the aftrek (lid 3 c needs onder 2°, and no destination changed at all).

Nothing about the two cases explains the difference: both exclusions protect
the same thing (no aftrek against a yield the Netherlands does not tax), they
stand in the same onderdeel, and 3.47 lid 3 c simply names one of them. The
twin power in art. 3.43 lid 2 (the minister may treat the reverse change as an
investment) also names onder 2° only. Through art. 8 lid 1 Wet Vpb 1969, which
applies art. 3.11 and art. 3.31 to 3.52 Wet IB 2001, the same holds in the
vennootschapsbelasting.

Class: **policy incoherence** (two exclusions with the same rationale, side
by side in one onderdeel, and a clawback rule that covers one of them).
Provenance: the defect as written is **proved in Rocq** (the QEX and that lid
3 never looks at the bosbedrijf facts); that the two exclusions share their
rationale, and that the gap is unintended, is **reading**.

## Statute

> **Art. 3.47 lid 1 to 4 Wet IB 2001** (BWBR0011353, 2026-01-01_1 and
> 2026-02-21_0, identical). 1. Indien in een kalenderjaar tegen
> overdrachtsprijzen voor een bedrag van meer dan € 2.900 aan goederen wordt
> vervreemd, wordt van de overdrachtsprijzen een gelijk percentage als ter
> zake van de investering in die goederen als investeringsaftrek in
> aanmerking is genomen, ten bate van de winst over dat jaar gebracht
> (desinvesteringsbijtelling). 2. Desinvesteringsbijtelling heeft alleen
> plaats voorzover de vervreemding plaatsvindt binnen vijf jaar na het begin
> van het kalenderjaar waarin de investering heeft plaatsgevonden en wordt
> over geen hoger bedrag berekend dan het investeringsbedrag voorzover
> daarover investeringsaftrek in aanmerking is genomen. 3. Met vervreemding
> wordt gelijkgesteld: a. het onttrekken van een goed aan de onderneming; b.
> het wijzigen van de bestemming van een goed zodanig dat dit gaat voldoen aan
> de omschrijving van artikel 3.45, tweede lid, onderdeel a, en vierde lid,
> onderdeel a, en c. het wijzigen van de bestemming van een goed zodanig dat
> dit gaat voldoen aan de omschrijving van artikel 3.45, eerste lid,
> onderdeel a, onder 2°. 4. Voor de toepassing van het derde lid geldt de
> waarde in het economische verkeer van het goed als overdrachtsprijs.

> **Art. 3.47 lid 7.** Onze Minister kan bepalen dat het derde lid, onderdeel
> c, of het zesde lid niet van toepassing is.

> **Art. 3.45 lid 1 (aanhef and onderdeel a).** Voor de investeringsaftrek
> behoren niet tot de bedrijfsmiddelen: a. bedrijfsmiddelen die zijn bestemd
> om – direct of indirect – hoofdzakelijk te worden gebruikt: 1°. voor de
> uitoefening van het bosbedrijf als bedoeld in artikel 3.11, eerste lid,
> tenzij de voordelen daaruit volgens artikel 3.11, tweede lid, tot de winst
> behoren; 2°. voor het drijven van een onderneming, of een gedeelte van een
> onderneming, op de winst waarvan een regeling ter voorkoming van dubbele
> belasting van toepassing is;

> **Art. 3.11 lid 1 to 3.** 1. Tot de winst behoren niet voordelen uit
> bosbedrijf. 2. Een belastingplichtige die het bosbedrijf uitoefent, kan de
> inspecteur verzoeken om het eerste lid op hem niet van toepassing te doen
> zijn. Bij inwilliging van het verzoek geldt dit tot wederopzegging door de
> belastingplichtige maar ten minste voor tien jaar. [...] 3. De waarde van
> de tot het bosbedrijf behorende bezittingen wordt op het tijdstip met
> ingang waarvan het eerste lid niet meer van toepassing is en op het
> tijdstip onmiddellijk voorafgaand aan dat waarop het eerste lid weer van
> toepassing is, gesteld op de waarde in het economische verkeer.

> **Art. 3.43 lid 2.** Onze Minister kan bepalen dat met investeren tot door
> hem vast te stellen bedragen wordt gelijkgesteld het wijzigen van de
> bestemming van een bedrijfsmiddel als bedoeld in artikel 3.45, eerste lid,
> onderdeel a, onder 2°, zodanig dat het bedrijfsmiddel voortaan hoofdzakelijk
> wordt gebruikt voor het in Nederland drijven van een onderneming of gedeelte
> van een onderneming.

(Art. 3.11 lid 3 revalues the bosbedrijf assets when lid 1 applies again; that
taxes hidden reserves, not the investeringsaftrek, which is an extra deduction
outside the book value.)

## Red: the counterexample (`theories/DesinvesteringBosbedrijf.v`)

Encoding. The facts about the asset before and after an event are inputs
(`GoedStand`: used mainly in the bosbedrijf; a verzoek under 3.11 lid 2 in force;
used for a relieved enterprise, onder 2°; ter beschikking aan derden, 3.45 lid
2 a; ter beschikking as in 3.45 lid 4 a). So are the open-textured "onttrekken
aan de onderneming" and "wijzigen van de bestemming". "Gaat voldoen aan de
omschrijving" is read as: not before, but after. Lid 3 b is read disjunctively
(lid 2 a or lid 4 a); no scenario involves it, so the QEX holds under either
reading. The bijtelling (lid 1, 2, 4) is computed in cents for one goed:
aftrek × min(waarde, investeringsbedrag) / investeringsbedrag, when the event is
within five years and the value exceeds € 2.900. The KIA comes from the 2026
table of cycle 10 (`kia_2026`). Not modelled: lid 5 and 6 (ongedaan maken), lid
7, art. 3.51, several goods in one year.

| Theorem | Statement |
|---|---|
| `dv_kia_2026` | Bert's € 50.000 tractor for akkerbouw (2026): KIA € 14.000 |
| `dv_kia_bos_bij_aanvang` | bought for the exempt bosbedrijf: KIA € 0 |
| `dv_qex_geen_bijtelling` | **QEX 1**: moved into the exempt bosbedrijf in 2027 (value € 40.000), nothing onttrokken: bijtelling € 0 |
| `dv_buitenland_wel_bijtelling` | Carla moves the same tractor to a German vaste inrichting: bijtelling € 11.200 |
| `dv_kia_dirk` | Dirk's € 50.000 forestry machine under a 3.11 lid 2 verzoek (2026): KIA € 14.000 |
| `dv_qex_verzoek_eindigt` | **QEX 2**: the verzoek ends 2028-01-01; the machine now meets onder 1°, bijtelling € 0 |
| `dv_lid3_blind_voor_bosbedrijf` | for every event: erasing the bosbedrijf facts does not change lid 3 |
| `dv_alleen_bos_nooit_gelijkgesteld` | an event that changes only bosbedrijf facts and withdraws nothing is never a deemed vervreemding |
| `dv_asymmetrie` | the same change of destination: into onder 2° deemed vervreemding, into onder 1° not |

Assumption of the QEX, stated: the bosbedrijf is part of the same enterprise
(art. 3.11 exempts its voordelen, not the enterprise), so moving the tractor is
not "onttrekken aan de onderneming". If a court held the bosbedrijf to be a
separate enterprise and the move an onttrekking, QEX 1 would fail. QEX 2 does
not depend on this: nothing moves.

## History: which act introduced the wording

* **Stb. 2000, 215** (Wet IB 2001, in werking 2001-01-01), art. 3.47 lid 3 c:
  "het wijzigen van de bestemming van een goed zodanig dat dit gaat voldoen aan
  de omschrijving van artikel 3.45, eerste lid, onderdeel b, onder 2°", with
  the bosbedrijf exclusion already in art. 3.45 lid 1 onderdeel b onder 1°
  (text read in the official HTML, `zoek.officielebekendmakingen.nl/stb-2000-215.html`).
* The first BWB version of every year 2002-2026 has this onderdeel c in two
  wordings only: "onderdeel b, onder 2°" (2002-2013) and "onderdeel a, onder 2°"
  (from 2014).
* **Stb. 2013, 565** (Belastingplan 2014, in werking 2014-01-01), art. I,
  onderdeel E, 2: "In onderdeel c wordt «onderdeel b» vervangen door:
  onderdeel a." (relettering after art. 3.45 lid 1 onderdeel a, the € 450
  limit, moved to lid 2, onderdeel D).
* So the gap is in the original text of 2001. According to the Fiscale
  Encyclopedie De Vakstudie (seen only as a search-result excerpt), lid 3 and 4
  correspond to art. 11a lid 2 Wet IB 1964; that text was not read, so whether
  the gap dates from before 2001 is not determined.

## Green: the proposed amendment (`theories/DesinvesteringBosbedrijfWijziging.v`)

Suggested wetswijziging:

> Artikel 3.47, derde lid, van de Wet inkomstenbelasting 2001 wordt als volgt
> gewijzigd:
>
> 1. In onderdeel b wordt «vierde lid, onderdeel a, en» vervangen door:
>    vierde lid, onderdeel a,.
> 2. In onderdeel c wordt «onder 2°.» vervangen door: onder 2°, en.
> 3. Na onderdeel c wordt een onderdeel toegevoegd, luidende:
>
>    d. het gaan voldoen van een goed aan de omschrijving van artikel 3.45,
>    eerste lid, onderdeel a, onder 1°, doordat de bestemming van het goed
>    wordt gewijzigd of doordat artikel 3.11, eerste lid, weer op de
>    belastingplichtige van toepassing wordt.

Why this form. Onderdeel d names both ways in which an asset can come to fall
under onder 1° (its use changes, or the voordelen become exempt again at the
end of a verzoek under art. 3.11 lid 2); onderdeel c is left as it is, so that
the minister's power of lid 7 ("het derde lid, onderdeel c") keeps its present
reach, matching art. 3.45 lid 5, which also covers onder 2° only. Lid 4 (the
waarde in het economische verkeer as overdrachtsprijs) applies to d without
change. Art. 3.43 lid 2 (the reverse change as an investment) is not extended;
whether it should be is a policy question this cycle does not answer.

What is proved (relative to the model of the Red file; the facts and the
open-textured notions stay inputs):

| Theorem | Statement |
|---|---|
| `dv_nieuw_qex_bert` | QEX 1 resolved: Bert's move into the bosbedrijf gives € 11.200, the same as Carla's move abroad |
| `dv_nieuw_qex_dirk` | QEX 2 resolved: the end of Dirk's verzoek gives € 12.600 (28% of € 45.000) |
| `dv_nieuw_na_termijn` | after the five years of lid 2 still nothing |
| `dv_nieuw_uitbreiding` | every current deemed vervreemding stays one |
| `dv_nieuw_elders_gelijk` | for every event by which the asset does not come to fall under onder 1°, the amended lid 3 is the current one |
| `dv_nieuw_bijtelling_elders_gelijk` | the same for the bijtelling, for every amount and term |
| `dv_nieuw_1_en_2_gelijk` | a change of destination into onder 1° or into onder 2° is a deemed vervreemding |
| `dv_nieuw_niets_veranderd` | an event that changes no fact and withdraws nothing is no vervreemding, amended or current |
| `dv_nieuw_d_alleen_bij_overgang` | d does not catch an asset that already fell under onder 1° (and so had no aftrek) |

Names: "elders_gelijk" is conditional on the stated hypothesis (not coming
under onder 1°); nothing is claimed about practice or about the reverse
direction of art. 3.43 lid 2.

### Lint (against the BWB XML, `make lint`, lines `2026-12-16` in `lint.tsv`)

Checked against `sources/BWBR0011353_2026-01-01_1.xml`; the latest
consolidation 2026-02-21_0 has the same text for art. 3.11, 3.43, 3.45 and
3.47 (compared lid by lid). Result: **all pass**.

* art. 3.47 lid 3: «vierde lid, onderdeel a, en» occurs exactly once (in
  onderdeel b); «onder 2°.» occurs exactly once and onderdeel c exists (it is
  the end of c); onderdeel d does not exist yet (new and free; the linter now
  checks inserted onderdelen with a `!` path, e.g. `!d`).
* art. 3.47 lid 4 (overdrachtsprijs for "het derde lid") and lid 7 («het derde
  lid, onderdeel c, of het zesde lid», deliberately unchanged) exist verbatim.
* the cited art. 3.45, eerste lid, onderdeel a, onder 1° exists (path `a/1`),
  with the words "voor de uitoefening van het bosbedrijf als bedoeld in
  artikel 3.11, eerste lid, tenzij [...] tot de winst behoren"; art. 3.45 lid 5
  covers «het eerste lid, onderdeel a, onder 2°, en het vierde lid, onderdeel
  a,» only.
* the cited art. 3.11, eerste lid, exists («Tot de winst behoren niet voordelen
  uit bosbedrijf.»); "weer [...] van toepassing" follows lid 3 («het eerste lid
  weer van toepassing is») and the verzoek of lid 2 («kan de inspecteur
  verzoeken om het eerste lid op hem niet van toepassing te doen zijn»).
* cross-references point where intended: "artikel 3.45, eerste lid, onderdeel
  a, onder 1°" is the bosbedrijf exclusion, "artikel 3.11, eerste lid" the
  exemption itself.

## Refactor

What changed, without changing any statement (`make statements-diff
BASE=<Green commit>` and `BASE=dd0d277`, the base of this PR: every statement
unchanged):

* **Art. 3.47 lid 3 as data.** The Red file wrote lid 3 as one boolean
  formula and the Green file added onderdeel d by an `||`. Now lid 3 is a list
  of onderdelen (`Gelijkstelling`: letter and the events it catches) and
  `gelijkgesteld_met` asks whether some onderdeel catches the event; the
  current lid 3 is `lid3_2026 = [a; b; c]` and the amended one is
  `lid3_nieuw = lid3_2026 ++ [d]`, so the amendment is visibly an insertion
  after onderdeel c (`lid3_nieuw_letters`: letters 1 to 4). The shared pattern
  of onderdelen b, c and d ("het wijzigen van de bestemming [...] zodanig dat
  dit gaat voldoen aan de omschrijving van ...") is one definition,
  `door_bestemming`. Lemmas: `gelijkgesteld_met_app` (a list split in two),
  `gelijkgesteld_2026_formule` (the list is the written-out text, so the
  change is proved harmless), `gelijkgesteld_nieuw_eq` (amended = current or
  d), `lid3_d_door_bestemming` (d covers the bestemming pattern of c, for
  onder 1°). The Green proofs now go through these lemmas instead of
  unfolding.
* **Second-reading tool.** `scripts/check_quotes.py` (`make quotes
  DOC=<write-up> [XML=<file>]`) checks that every "> **Art. N** ..." quote of
  a write-up is verbatim in the official XML (fragments split at "[...]", lid
  and onderdeel markers ignored). Run on this write-up against the
  2026-01-01_1 copy in `sources/` and a fresh download of 2026-02-21_0: 6 of 6
  fragments verbatim. Run on yesterday's write-up (cycle 10): 6 of 6 verbatim.
  Not in CI (needs python3), like `make lint`.

* **Checks.** `make statements-diff` against the Green commit (634
  statements), the Red commit (625) and the base `dd0d277` (616): all
  unchanged. Build, `make check-admits`, `make audit` (370 headline, 639
  overall, all closed) and `make lint` pass. Note for later cycles: before the
  first push the Red and Green files used the names `Stand` and
  `onderdeel_a`/`_c`, which already exist in `RoerendeZaken`/`EigendomVoorbeelden`
  and `CombinatiekortingGelijk`; since `scripts/statements.sh` imports every
  module and prints names unqualified, that shadowing made statements-diff
  report other modules' statements as changed. They were renamed
  (`GoedStand`, `lid3_a` to `lid3_d`) in the unpushed commits; nothing that was
  ever pushed was renamed.

## Second reading

A separate re-read on 2026-12-16 against freshly downloaded official texts
(BWBR0011353 2026-02-21_0, the latest consolidation; Stb. 2013, 565 XML and
Stb. 2000, 215 HTML from zoek.officielebekendmakingen.nl; Wet Vpb 1969
BWBR0002672 2026-01-01_0):

* the statute quotes of this write-up: verbatim (`make quotes`, see above);
* art. 3.47 lid 3 onderdeel c in the original text: "[...] artikel 3.45, eerste
  lid, onderdeel b, onder 2°.", with the bosbedrijf exclusion already in art.
  3.45 lid 1 onderdeel b onder 1°: confirmed;
* Stb. 2013, 565 art. I, onderdeel E (relettering of 3.47 lid 3 b and c) and
  onderdeel D, 1 (3.45 lid 1 onderdeel a vervalt, relettering): confirmed
  verbatim; in werking 2014-01-01 (art. XXXVII);
* art. 8 lid 1 Wet Vpb 1969 names art. 3.11 and "3.31 tot en met 3.52": confirmed;
* the lint of the amendment re-run against the 2026-02-21_0 text (identical
  for art. 3.11, 3.43, 3.45, 3.47): all pass.

Not re-checked by a second reading: the version history 2002-2026 (read from
BWB copies downloaded in earlier cycles, one pass) and the claim that the gap
is unintended (reading).

## Not checked

The parliamentary history was not read: not the Wet IB 2001 (Kamerstukken 26
727), not art. 11a Wet IB 1964, not the Belastingplan 2014 beyond the
wijzigingsopdracht itself. No case law was searched beyond one web search
(which returned only statute texts and a commentary excerpt), no Belastingdienst
practice (whether inspecteurs already claw back in such cases, e.g. through
"onttrekken", is not known), no literature beyond the search-result excerpt of
the Vakstudie. No claim is made about how a court would decide QEX 1 or 2 today.

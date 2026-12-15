# Cycle 10 (2026-12-15): art. 10.10 lid 1 Wet IB 2001 switches off the bosbedrijf exclusion of art. 3.45 for a Caribbean vaste inrichting, by a renumbering that went wrong

Stacked on PR #11 (cycle 9, branch `cycle/2026-12-14-lb-22a-arbeidsinkomen`),
itself stacked on #10 and #9. At the start of this cycle PRs #9, #10 and #11 were
open and unmerged (checked with `gh pr list`; #4 to #8 are merged), so this PR
is stacked on the newest, #11; base commit `c08f1d7`.

Picking rule, in the order of the brief. (1) The known income-tax findings of
the repository are all taken (column III, cycle 3; arbeidskorting window, cycle
4) or are not defects of the statute (finding 1, the phase-out of the
arbeidskorting above the top rate, is policy; finding 4, € 1.555,32 against the
published € 1.556 for the AOW-age AHK, is a difference between the statute and a
Belastingdienst table, not within the statute). (2) Vacuous provisions: none
found in art. 8.1 to 8.19 beyond those already logged (read: 8.2, 8.3 to 8.10,
8.17, 8.18, 8.19 and Wet LB 22 to 22d). (3) Conflicts next to the covered area:
a script listed every cross-reference "artikel X[, n-de lid]" inside the Wet IB
2001 (2026-01-01_1) that points at an article marked "Vervallen" or at a lid
that does not exist. Apart from "zoals dat luidde op ..." references (intended)
and the withdrawn, never-in-force art. 8.22, it found one: art. 10.10 lid 1,
"artikel 3.51, eerste lid", where art. 3.51 has no leden. Reading the version
history of that lid gave the defect of this cycle, next to the investeringsaftrek
(art. 3.40 to 3.47) that the covered income-tax area feeds into.

## Read: the defect in plain language

Art. 10.10 lid 1 lets an ondernemer with a vaste inrichting in Aruba, Curaçao,
Sint Maarten or the BES islands (Bonaire, Sint Eustatius, Saba) have the
investeringsaftrek (KIA, EIA, MIA) on the assets of that vaste inrichting.
Without it, art. 3.45 lid 1 onderdeel a onder 2° would always bar the aftrek,
because the profit of such a vaste inrichting is relieved under a regeling ter
voorkoming van dubbele belasting. So 10.10 "deviates" from that exclusion, and
from its twin in lid 4 (assets made available to such an enterprise).

From 2003 to 2011 it said exactly that: "in afwijking van artikel 3.45, eerste
lid, onderdeel b, onder 2°, en derde lid, onderdeel b". Today it says "in
afwijking van artikel 3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a,
onder 2°". The "onder 2°" has wandered from lid 1 to lid 4. The deviation now
covers the whole of onderdeel a of lid 1, so also onder 1°: assets used mainly
in a bosbedrijf whose voordelen are outside the winst (art. 3.11 lid 1). Such an
asset never gets the investeringsaftrek in the Netherlands, because its yield is
untaxed; in a Caribbean vaste inrichting it now does. Nothing about double
taxation explains that, and the drafting history (below) says no change was
intended.

A second, harmless reference defect sits in the same sentence: "artikel 3.51,
eerste lid". Art. 3.51 has had no numbered leden since 2004 (its lid 2, on the
scholingsaftrek, was dropped by Stb. 2003, 526); the meaning (art. 3.51 as a
whole) is clear, but the citation points at nothing.

Class: **reference** (a cross-reference that drifted when the text it points
at was renumbered and relettered).

## Statute

> **Art. 10.10 lid 1 Wet IB 2001** (BWBR0011353, 2026-01-01_1 and 2026-02-21_0,
> identical). De artikelen 3.40 tot en met 3.47, artikel 3.51, eerste lid, en
> artikel 3.52, eerste lid, onderdeel b, zijn in afwijking van artikel 3.45,
> eerste lid, onderdeel a, en vierde lid, onderdeel a, onder 2°, van
> overeenkomstige toepassing op investeringen in bedrijfsmiddelen die worden
> toegerekend aan het vermogen van een vaste inrichting die gelegen is in Aruba,
> Curaçao, Sint Maarten of de BES eilanden, met dien verstande dat de tabel die
> is opgenomen in artikel 3.41, tweede lid, afzonderlijk wordt toegepast op deze
> investeringen.

> **Art. 3.45 lid 1.** Voor de investeringsaftrek behoren niet tot de
> bedrijfsmiddelen: a. bedrijfsmiddelen die zijn bestemd om – direct of
> indirect – hoofdzakelijk te worden gebruikt: 1°. voor de uitoefening van het
> bosbedrijf als bedoeld in artikel 3.11, eerste lid, tenzij de voordelen
> daaruit volgens artikel 3.11, tweede lid, tot de winst behoren; 2°. voor het
> drijven van een onderneming, of een gedeelte van een onderneming, op de winst
> waarvan een regeling ter voorkoming van dubbele belasting van toepassing is;
> b. gronden, [...] g. dieren.
>
> **Art. 3.45 lid 4.** Voor de energie-investeringsaftrek en de
> milieu-investeringsaftrek behoren tot de bedrijfsmiddelen mede niet
> bedrijfsmiddelen: a. die zijn bestemd om – direct of indirect – hoofdzakelijk
> ter beschikking te worden gesteld aan: 1°. niet in Nederland wonende
> natuurlijke personen of gevestigde lichamen, of 2°. natuurlijke personen of
> lichamen voor het drijven van een onderneming of een gedeelte van een
> onderneming, op de winst waarvan een regeling ter voorkoming van dubbele
> belasting van toepassing is, of b. waarvan het investeringsbedrag minder
> bedraagt dan € 2.500.
>
> **Art. 3.45 lid 5.** Onze Minister kan bepalen dat het eerste lid, onderdeel
> a, onder 2°, en het vierde lid, onderdeel a, niet van toepassing zijn.

> **Art. 3.11 lid 1.** Tot de winst behoren niet voordelen uit bosbedrijf.

> **Art. 3.51.** De investeringsaftrek en de desinvesteringsbijtelling vinden
> plaats volgens de regels voor het tijdvak waarin de investering heeft
> plaatsgevonden.

Art. 3.45 lid 5, the Minister's power to switch off the double-taxation
exclusions, still names "het eerste lid, onderdeel a, onder 2°": the same
target as 10.10, cited precisely. Through art. 8 lid 1 Wet Vpb 1969 (which
declares art. 3.11, 3.31 to 3.52 and 10.10 Wet IB 2001 applicable) the same
text reaches the vennootschapsbelasting (**reading**, not modelled).
Extracts: `sources/IB2001_art10.10_lid1_3.45_3.51_2002-2026.txt`.

## QEX

`theories/InvesteringsaftrekCaribisch.v`. Art. 3.45 is data: each exclusion has
its place in the text (lid, onderdeel, "onder" number), the aftrekken it
applies to and the fact that triggers it. A reference "eerste lid, onderdeel a"
hits every exclusion of that onderdeel, "vierde lid, onderdeel a, onder 2°" one.
`afwijking_2026` is the text in force; `afwijking_2003_2011_hernummerd` is the
2003 to 2011 text in today's lettering.

Anna, ondernemer resident in the Netherlands, runs a bosbedrijf in a vaste
inrichting on Bonaire; no verzoek under art. 3.11 lid 2, so its voordelen are
not winst. The vaste inrichting's profit is relieved from double taxation. In
2026 she invests € 50.000 in a forestry tractor used mainly in that
bosbedrijf:

* text in force: KIA € 14.000, 28% of € 50.000 (`vi_qex_tekst_2026`);
* 2003 to 2011 text: € 0 (`vi_qex_2003_2011`), the same as for the same tractor
  in a Dutch bosbedrijf under the text in force (`vi_qex_binnenland`);
* the bosbedrijf exclusion goes for every aftrek, KIA, EIA and MIA
  (`vi_bos_uitsluiting_vervalt`).

For every fact pattern and every aftrek: the two texts differ only for a
Caribbean asset used mainly in a bosbedrijf whose voordelen are outside the winst
(`vi_verschil_alleen_bosbedrijf`); the text in force never excludes more
(`vi_tekst_2026_ruimer`); and it treats a Caribbean asset like a domestic one
with the double-taxation facts and the bosbedrijf fact erased
(`vi_tekst_2026_negeert_bosbedrijf`). The 3.51 citation:
`vi_3_51_eerste_lid_2003` (lid 1 existed in 2003), `vi_3_51_eerste_lid_leeg`
(no lid since 2004), against a table of the leden of art. 3.51 that is a
reading of the official text.

Faithfulness and abstractions: lid 1 b to g and lid 2 a and b are one input
each; lid 3 (MIA ignores lid 1 c and d) is not modelled (10.10 does not refer
to it); only the KIA amount is computed (art. 3.41 lid 2, 2026 table, one
investment); EIA and MIA percentages, art. 3.47, art. 10.10 lid 4 (the
relief is computed without the aftrek) and the regeling ter voorkoming van
dubbele belasting itself are not modelled. That the deviation from onder 1° is
unintended is **reading** (history below), not a theorem: Rocq proves only what
the two wordings do.

## Amending act behind the wording

BWB metadata of art. 10.10 and the Staatsblad texts (all in `sources/`):

* **Stb. 2002, 615** (bron of the 2003-01-01 version) put the investeringsaftrek
  into 10.10 lid 1 with "in afwijking van artikel 3.45, eerste lid, onderdeel b,
  onder 2°, en derde lid, onderdeel b" (unchanged by Stb. 2003, 527, 2005, 683,
  2007, 503, 2008, 567, 2010, 363 as far as this phrase goes).
* The Fiscale verzamelwet 2010 renumbered lid 3 of art. 3.45 into lid 4
  (retroactively to 1 December 2010) and left the reference in 10.10 alone
  (as the MvT below says; the 2010 act itself was not opened).
* **Stb. 2011, 562** (Wet van 24 november 2011, Fiscale verzamelwet 2011), art. I,
  onderdeel CC, onder 1: "In het eerste lid wordt «artikel 3.45, eerste lid,
  onderdeel b, en derde lid» vervangen door: artikel 3.45, eerste lid,
  onderdeel b, en vierde lid." The quoted words were not in the text (it read
  "onderdeel b, onder 2°, en derde lid"). The BWB consolidation of 2012-01-01
  dropped "onder 2°" and notes: "Abusievelijk is voor het eerste lid een
  wijzigingsopdracht geformuleerd die niet geheel juist is." The MvT
  (Kamerstukken II 2010/11, 32 810, nr. 3, on onderdelen J, K and CC onder 1):
  the references to "het derde lid van artikel 3.45" had "abusievelijk niet"
  been adapted to the renumbering; "Met de onderhavige wijzigingen wordt deze
  omissie hersteld." A renumbering, nothing more.
* **Stb. 2013, 565** (Wet van 18 december 2013, Belastingplan 2014), art. I,
  onderdeel Ka: "In artikel 10.10, eerste lid, wordt «artikel 3.45, eerste lid,
  onderdeel b, en vierde lid, onderdeel b» vervangen door: artikel 3.45, eerste
  lid, onderdeel a, en vierde lid, onderdeel a, onder 2°." (with onderdeel D,
  which struck lid 1 a, the € 450 threshold, relettered b to h into a to g, and
  split lid 4 a into 1° and 2°). Its anchor is the consolidated 2012 wording
  without "onder 2°"; it made that wording the enacted text, in force
  **1 January 2014**. The MvT (Kamerstukken II 2013/14, 33 752, nr. 3) does not
  mention onderdeel Ka (searched for "10.10"; it may come from a nota van
  wijziging, not checked).

So the wording was introduced by Stb. 2011, 562 (24 November 2011, in force
2012-01-01) through a non-matching wijzigingsopdracht, and fixed into the
enacted text by Stb. 2013, 565 (18 December 2013, in force 2014-01-01).
Whether the 2012 and 2013 consolidated text was the legal text before Stb.
2013, 565 is itself doubtful (a non-matching instruction); since 2014 it is.
The "artikel 3.51, eerste lid" citation dates from Stb. 2003, 526 (Wet van
18 december 2003, Belastingplan 2004), art. I, onderdeel J, which replaced art.
3.51 by one paragraph (in force 2004-01-01) without adapting 10.10.

## Proposed amendment (suggested wetswijziging)

> **Artikel I.** Artikel 10.10, eerste lid, van de Wet inkomstenbelasting 2001
> wordt als volgt gewijzigd:
>
> 1. «artikel 3.51, eerste lid,» wordt vervangen door: artikel 3.51,.
> 2. «artikel 3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a, onder
>    2°» wordt vervangen door: artikel 3.45, eerste lid, onderdeel a, onder 2°,
>    en vierde lid, onderdeel a, onder 2°.
>
> **Artikel II.** Deze wet treedt in werking met ingang van 1 januari van het
> kalenderjaar volgend op de bekendmaking.

The lid then reads: "De artikelen 3.40 tot en met 3.47, artikel 3.51, en artikel
3.52, eerste lid, onderdeel b, zijn in afwijking van artikel 3.45, eerste lid,
onderdeel a, onder 2°, en vierde lid, onderdeel a, onder 2°, van overeenkomstige
toepassing op [...]". No transitional rule is proposed: art. 3.51 (which 10.10
declares applicable) already makes the aftrek follow the rules of the tijdvak of
the investment, so investments made before the change keep their aftrek.
Alternative not chosen: also deviating from onder 1° on purpose. That is a
policy choice the history does not show anyone made.

Rocq: `theories/InvesteringsaftrekCaribischWijziging.v`. `afwijking_nieuw` is the
amended deviation. Proved: it is the 2003 to 2011 deviation in today's lettering
(`vi_nieuw_is_2003_2011`); the QEX is resolved, no KIA for Anna's tractor
(`vi_nieuw_qex`) and no aftrek of any kind (`vi_nieuw_qex_alle_aftrek`); what
10.10 is for still works, the same tractor outside a bosbedrijf keeps € 14.000
under both texts (`vi_nieuw_dta_blijft_weg`); for every fact pattern and aftrek a
Caribbean asset is treated exactly as a domestic asset with the double-taxation
facts erased (`vi_nieuw_als_binnenland_zonder_dta`), the bosbedrijf exclusion
holds everywhere again (`vi_nieuw_bosbedrijf_uitgesloten`), and outside the
defective case the amended rule equals the text in force
(`vi_nieuw_behoud`, and for the KIA amount `vi_nieuw_behoud_kia`). The
citation "artikel 3.51" finds its target in the 2003 table and in the table
since 2004 (`vi_nieuw_3_51`). No Axiom, Parameter, Admitted, admit or give_up
(`make check-admits`, `make audit`). Not proved: that the
Belastingdienst applies 10.10 to bosbedrijf assets today (not checked).

### Lint against the BWB XML

`make lint` (lines `2026-12-15` of `lint.tsv`), against
`sources/BWBR0011353_2026-01-01_1.xml`. This cycle adds an optional sixth
column to `lint.tsv` (and a fifth argument to `scripts/lint_amendment.py`): a
path such as `a/2` that must exist as a nested onderdeel ("onderdeel a, onder
2°") in the lid; a wrong path (tested with `a/3` and `b/2`) fails.

* art. 10.10 exists exactly once; lid 1 exists; the replaced words «artikel
  3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a, onder 2°» and
  «artikel 3.51, eerste lid,» each occur verbatim exactly once in lid 1: OK;
* cited onderdelen exist: art. 3.45 lid 1 onderdeel a onder 2° (the
  double-taxation exclusion, anchor checked in it), lid 1 onderdeel a onder 1°
  (bosbedrijf), lid 4 onderdeel a onder 2° (the double-taxation twin): OK;
* art. 3.51 exists and has no numbered leden (lint with lid `-`), so "artikel
  3.51" without a lid is unambiguous: OK;
* cross-references point at the intended provisions: the new wording of the
  deviation is the wording art. 3.45 lid 5 already uses for the same targets
  ("het eerste lid, onderdeel a, onder 2°, en het vierde lid, onderdeel a",
  verbatim in lid 5); art. 3.41 lid 2 (the table cited in the last words) and
  art. 3.52 lid 1 onderdeel b are untouched and exist: OK;
* no article, lid or onderdeel is inserted, so no free-number check is needed;
  the full new text of lid 1 was produced by applying the two replacements to
  the XML text (script), quoted above.

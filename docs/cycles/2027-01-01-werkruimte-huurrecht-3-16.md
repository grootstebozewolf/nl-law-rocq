# Cycle 27 (2027-01-01): art. 3.16 lid 13 Wet IB 2001 excepts a workspace only if lid 1 onderdelen a and b both hold, which is impossible

Stacked on the open cycle-26 PR #30 (branch `cycle/2026-12-31-schepenwet-3-22-3-23`), which was still open and unmerged when this cycle started. Base commit `fc2ba12`.

Selection: the known income-tax findings of the repository (art. 2.10 column III and the arbeidskorting window) were taken by earlier cycles, or are not defects of the statute. This cycle takes the second preference: a provision whose exception, read literally, can never trigger. Art. 3.16 concerns business profit, like the tonnage provisions of cycle 26.

## Defect in plain language

Art. 3.16 lid 1 Wet IB 2001 excludes the costs of a workspace in a dwelling that does not belong to the business assets, unless the workspace is a separate part of the dwelling and the taxpayer meets either onderdeel a or onderdeel b. Onderdeel a applies only "ingeval hij tevens een werkruimte buiten die woning ter beschikking heeft"; onderdeel b applies only "ingeval hij niet tevens een werkruimte buiten die woning ter beschikking heeft". Lid 1 itself joins them with "of".

Art. 3.16 lid 13 excludes the costs of a rental right that belongs to the business assets, except costs of a separate workspace for which "de belastingplichtige voldoet aan de voorwaarden, bedoeld in het eerste lid, onderdelen a en b". No taxpayer can both have and not have another workspace outside the dwelling.

Sanne, a physiotherapist, rents her home in 2027; the rental right belongs to her business assets. She has a separate workspace and no workspace outside the home, and earns her income chiefly in that workspace. The rent for the workspace is € 3.000 and for the rest of the home € 9.000. If the same workspace were in a private dwelling, lid 1 would not exclude its cost. Under the literal lid 13 she deducts nothing. Tom, who has the same workspace and also one outside the home and meets onderdeel a, likewise deducts nothing.

The explanatory memorandum says the exception was meant for an independent workspace. A reader or a court may read "onderdelen a en b" distributively, as referring to whichever of the two onderdelen applies to the taxpayer. The model shows the conjunction that the written word "en" expresses.

Defect class: vacuous condition.

Provenance: the results for Sanne and Tom are **proved in Rocq**. The explanation of the provisions and the alternative reading are **reading**; the statute quotes are **second reading**.

## Statute

Consolidation BWBR0011353 2027-01-01_0:

> **Art. 3.16 lid 1.** Bij het bepalen van de winst komen mede niet in aftrek kosten en lasten die verband houden met een werkruimte, de inrichting daaronder begrepen, ten behoeve van de belastingplichtige zelf in zijn niet tot zijn ondernemingsvermogen behorende woning, tenzij de werkruimte een naar verkeersopvatting zelfstandig gedeelte van de woning vormt en: a. ingeval hij tevens een werkruimte buiten die woning ter beschikking heeft, hij het gezamenlijke bedrag van zijn winst uit een of meer ondernemingen, belastbaar loon en belastbaar resultaat uit overige werkzaamheden hoofdzakelijk in de werkruimte in die woning verwerft, of b. ingeval hij niet tevens een werkruimte buiten die woning ter beschikking heeft, hij het gezamenlijke bedrag van zijn winst uit een of meer ondernemingen, belastbaar loon en belastbaar resultaat uit overige werkzaamheden hoofdzakelijk in of vanuit de werkruimte in die woning verwerft en in belangrijke mate in de werkruimte in die woning verwerft.

> **Art. 3.16 lid 13.** Bij het bepalen van de winst komen mede niet in aftrek kosten en lasten die verband houden met een tot het ondernemingsvermogen van de belastingplichtige behorend huurrecht of soortgelijk recht met betrekking tot een woning, kosten en lasten van de inrichting daaronder begrepen, ten behoeve van de belastingplichtige zelf, met uitzondering van kosten en lasten die verband houden met een werkruimte, de inrichting daaronder begrepen, die een naar verkeersopvatting zelfstandig gedeelte van de woning vormt en ter zake waarvan de belastingplichtige voldoet aan de voorwaarden, bedoeld in het eerste lid, onderdelen a en b.

Extracts are in `sources/IB2001_art3.16_lid13_werkruimte_2005-2027.txt`.

## The QEX (`theories/WerkruimteHuurrecht.v`)

Amounts are in cents.

* `hw_a_en_b_sluiten_elkaar_uit`: no workspace meets both onderdelen a and b (**proved in Rocq**).
* `hw_qex`: Sanne meets onderdeel b and Tom meets onderdeel a; lid 1 excludes neither workspace cost, while the literal lid 13 allows neither any deduction. Costs outside the scope of lid 13 remain deductible (**proved in Rocq**).
* `hw_lid13_uitzondering_vacuous` and `hw_lid13_niets_aftrekbaar`: under the literal lid 13 the exception never applies, and no cost within the scope of lid 13 is left deductible by it (**proved in Rocq**).

## Amending act

Art. 3.16 lid 13 was added by art. I onderdeel Db of the Wet van 21 december 2016, houdende wijziging van enkele belastingwetten en enige andere wetten (Belastingplan 2017), Stb. 2016, 544, signed 21 December 2016 and published 29 December 2016. Art. XVI lid 1 brought it into force on 1 January 2017. It was absent from the consolidation 2016-01-01_0 and present in 2017-01-01_0. The current wording of lid 1 is already present in 2005-01-01_0. In the cached first consolidations of each year from 2017 to 2026 and in 2027-01-01_0, lid 13 is unchanged. Later changes to other parts of art. 3.16, most recently Stb. 2024, 434 from 1 January 2025, left lid 13 as it was.

## Proposed amendment (`theories/WerkruimteHuurrechtWijziging.v`)

> **Artikel I**
>
> De Wet inkomstenbelasting 2001 wordt als volgt gewijzigd:
>
> In artikel 3.16, dertiende lid, wordt «het eerste lid, onderdelen a en b» vervangen door «het eerste lid, onderdeel a of onderdeel b».
>
> **Artikel II**
>
> Deze wet treedt in werking met ingang van 1 januari 2028 en vindt voor het eerst toepassing met betrekking tot het kalenderjaar 2028.

Art. 3.16 lid 13 then ends: "en ter zake waarvan de belastingplichtige voldoet aan de voorwaarden, bedoeld in het eerste lid, onderdeel a of onderdeel b." The workspace must still be a separate part of the dwelling naar verkeersopvatting. The article references in art. 3.19 lid 1 and art. 3.95 lid 1 remain correct without change.

Lint result: `make lint` passes; all 6 new entries for 2027-01-01 in `docs/cycles/lint.tsv` are OK against `sources/BWBR0011353_2027-01-01_0.xml`. Art. 3.16 lid 13 exists and contains the replaced words once; art. 3.16 lid 1 onderdelen a and b exist and contain the two alternative conditions; art. 3.19 lid 1 and art. 3.95 lid 1 refer to the same provisions. The amendment inserts no new article, lid or onderdeel.

* `hw_nieuw_qex`: Sanne and Tom each deduct € 3.000; the € 9.000 for the rest of the home remains excluded, and the second sentence of art. 3.19 lid 1 still switches off the addition for private use (**proved in Rocq**).
* `hw_nieuw_qex_alleen_werkruimte`: if the only cost is the rent of Sanne's workspace, the current literal text allows no deduction and switches off the addition of art. 3.19 lid 1; the proposal allows the whole deduction and leaves that addition in place (**proved in Rocq**).
* `hw_nieuw_werkruimte_als_lid1` and `hw_nieuw_uitzondering_bestaat`: for every workspace cost within lid 13, the proposal excludes it exactly when lid 1 would exclude it for a private dwelling, and there is a workspace whose costs are excepted (**proved in Rocq**).
* `hw_nieuw_behoudt`: deduction and the decision under art. 3.19 lid 1 stay as under the current text for every list in which no workspace meets the exception of lid 1 (**proved in Rocq**).
* `hw_nieuw_buiten_bereik` and `hw_nieuw_blijft_uitgesloten`: costs outside the scope of lid 13 are unchanged; other costs of the dwelling and costs of a workspace that is not separate remain excluded (**proved in Rocq**).
* `hw_nieuw_sluit_niet_meer_uit`: the proposal excludes no cost that the literal current text allows (**proved in Rocq**).

## Refactor

`hw_lid13_met` defines art. 3.16 lid 13 with the combination of lid 1 onderdelen a and b as an argument: the current lid 13 is `hw_lid13_met andb` and the proposed lid 13 is `hw_lid13_met orb`. `hw_bijtelling_met` computes the decision under art. 3.19 lid 1 for both. `hw_aftrek_bijtelling_gelijk` lifts agreement on individual costs to the deduction and the addition for a whole list, and replaces the two separate proofs in the Green file. `make statements-diff BASE=1d3aa20` reports all 1011 statements of Green unchanged (1012 now).  No existing theorem was renamed.

## What was and wasn't checked

* Parliamentary history: 70 XML documents of Kamerstukken 34 552 (Belastingplan 2017), retrieved through the official publications repository, were searched for "3.16". Only nr. 20, the derde nota van wijziging of 4 November 2016, contained it; that document was read in full. Its introduction says the costs of a rented dwelling are excluded "met uitzondering van de kosten en lasten die zien op een zogenoemde zelfstandige werkruimte (eigen opgang en sanitair)". Its article-by-article explanation repeats "onderdelen a en b". Nr. 14 was also found when searching for "huurrecht"; only the passages around that word were read. Documents of that dossier without an XML file, the debates, and the parliamentary history of lid 1 and of lid 14 were not read.
* Case law: two web searches were made. They found references to HR 12 augustus 2016, ECLI:NL:HR:2016:1899, the judgment that led to lid 13, which is described here only as nr. 20 describes it. The judgment itself was not read. One other page about a rental workspace returned an error when fetched. No case-law database was searched systematically.
* Belastingdienst practice: not checked.
* Later legislation: the latest consolidation in the BWB manifest on 2027-01-01 was Wet IB 2001 2027-01-01_0, in force that day; the manifest listed no future consolidation. Legislation adopted but not yet consolidated was not checked.
* Second reading: art. 3.16 leden 1, 11, 13 and 14 and art. 3.19 lid 1 were read again in a fresh download of the official 2027-01-01_0 consolidation, which is byte-identical to the saved file. Lid 11 equates persons in the taxpayer's household with the taxpayer; the model does not treat them separately. Lid 14, added from 1 January 2025 for a dwelling that belongs to the business assets, refers to the exclusion of lid 1 as a whole (**second reading**).
* Provenance: the QEX and the fix are **proved in Rocq**. The statute quotes and the existence of the cited provisions are **second reading**. The description of the alternative distributive reading, the attribution to Stb. 2016, 544, and the content of the parliamentary explanation are **reading**.

# Cycle 28 (2027-01-02): art. 3.54a lid 3 Wet IB 2001 writes the terugkeerreserve factor as (100-L/100), 99,81 at the 19% corporate tax rate

Stacked on the open cycle-27 PR #31 (branch `cycle/2027-01-01-werkruimte-huurrecht-3-16`), which was still open and unmerged when this cycle started. Base commit `8785bce`.

Selection: the known income-tax findings of the repository (art. 2.10 column III and the arbeidskorting window) were taken by earlier cycles, or are not defects of the statute. No new vacuous provision was taken. This cycle takes the third preference: a wrong result in a provision adjacent to the area already covered. Art. 3.54a concerns business profit, like art. 3.16 of cycle 27.

## Defect in plain language

Art. 3.54a Wet IB 2001 forms a terugkeerreserve when a shareholder continues the enterprise of a dissolved nv or bv as an income-tax entrepreneur (art. 14c Wet op de vennootschapsbelasting 1969). Under lid 2 the reserve is half of the shareholder's transfer gain, after subtracting the amount of lid 3. Lid 3 sets that amount at "(100-L/100) deel" of the corporate profit left out of taxation, where L is the percentage of the lowest corporate tax rate. In 2027, L is 19 (art. 22 Wet Vpb 1969).

With the ordinary precedence of division over subtraction, (100-L/100) = 100 − 0,19 = 99,81. Until the end of 2018, lid 3 used fixed percentages: 65%, 68%, 69%, 76% and finally 80%. The explanatory memorandum of the 2018 act describes the former 80% as 100% minus the lowest corporate tax rate. That description gives ((100-L)/100), which is 0,81 for L = 19.

Marieke dissolves her Dutch BV in 2027 and continues its enterprise; she is its sole shareholder. Her transfer gain is € 120.000 and the corporate profit left out of taxation is € 100.000, none of it subject to a reduction for double taxation. The literal lid 3 subtracts € 9.981.000, and Marieke gets a negative reserve of € 4.930.500. With the fraction described in the memorandum, € 81.000 is subtracted and she gets a positive reserve of € 19.500.

A reader or a court may apply the fraction described in the explanatory memorandum instead of the printed formula. This file and the Red theorem describe the formula as printed.

Defect class: conflicting figures.

Provenance: the results for Marieke and the general difference between the two factors are **proved in Rocq**. The explanation and the alternative reading are **reading**; the statute quotes are **second reading**.

## Statute

Consolidation BWBR0011353 2027-01-01_0:

> **Art. 3.54a lid 1.** Indien de belastingplichtige de onderneming van een vennootschap waarvan hij aandelen of winstbewijzen houdt, in het kader van de ontbinding van die vennootschap met toepassing van artikel 14c van de Wet op de vennootschapsbelasting 1969, voortzet of mede voortzet, wordt op het tijdstip van de voortzetting op de balans van de onderneming een reserve gevormd (positieve of negatieve terugkeerreserve).

> **Art. 3.54a lid 2.** De terugkeerreserve wordt gesteld op de helft van het vervreemdingsvoordeel dat op grond van artikel 4.24a of artikel 4.42a voor de heffing buiten aanmerking blijft, na het vervreemdingsvoordeel eerst te hebben verminderd met het bedrag bedoeld in het derde lid. Indien deze vermindering leidt tot een positief bedrag, ontstaat er een positieve terugkeerreserve welke ten laste van het vermogen van de voortgezette onderneming komt. Wanneer deze vermindering leidt tot een negatief bedrag, ontstaat er een negatieve terugkeerreserve ter grootte van de helft van het negatieve bedrag; een negatieve terugkeerreserve komt in mindering op de winst bij staking van de onderneming. [...]

> **Art. 3.54a lid 3.** Het bedrag waarmee het vervreemdingsvoordeel wordt verminderd wordt gesteld op (100-L/100) deel van de winst die volgens artikel 14c, eerste lid in verbinding met het tweede lid, van de Wet op de vennootschapsbelasting 1969 voor de heffing van de vennootschapsbelasting buiten aanmerking blijft, voorzover deze winst is toe te rekenen aan het aandeel van de belastingplichtige in de vennootschap. Daarbij staat L voor het percentage van het laagste tarief, bedoeld in artikel 22 van de Wet op de vennootschapsbelasting 1969, geldend op het tijdstip van de voortzetting, bedoeld in het eerste lid. [...]

Extracts are in `sources/IB2001_art3.54a_lid3_terugkeerreserve_2002-2027.txt`.

## The QEX (`theories/TerugkeerreserveFormule.v`)

Amounts are exact rationals in euros. The reserve is signed: a negative value is a negative reserve of the opposite magnitude.

* `tk_qex`: Marieke's literal factor is 99,81, lid 3 subtracts € 9.981.000 and her reserve is −€ 4.930.500; the fraction described in the memorandum gives +€ 19.500, and the 80% of 2018 gives +€ 20.000 (**proved in Rocq**).
* `tk_factoren_verschil`: for every L, the written factor exceeds the fraction (100 − L)/100 by 99 (**proved in Rocq**).
* `tk_letterlijk_minstens_99`: for every L up to 100, the written factor is at least 99 (**proved in Rocq**).

## Amending act

Art. 7.1 onderdeel A, under 1, of the Wet van 19 december 2018 tot wijziging van enige wetten in verband met enkele maatregelen voor het bedrijfsleven (Wet bedrijfsleven 2019), Stb. 2018, 505, signed 19 December 2018 and published 28 December 2018, replaced «80%» in art. 3.54a lid 3 by «(100-L/100) deel». Art. 9.2 lid 1 brought it into force on 1 January 2019. The printed formula is already that of the amending act itself, so it is not a consolidation error.

Before that, lid 3 stated fixed percentages: 65% in the earliest consolidation in the manifest (2002-04-01_0), 68% from 2005, 69% from 2006, 76% from 2007 and 80% from 2011. In all 772 consolidations listed in the BWB manifest on 2027-01-02, the factor of lid 3 changed only at those points; from 2019-01-01_0 through 2027-01-01_0 it is (100-L/100). Lid 2 is the same in all of them (**reading**).

## Proposed amendment (`theories/TerugkeerreserveFormuleWijziging.v`)

> **Artikel I**
>
> De Wet inkomstenbelasting 2001 wordt als volgt gewijzigd:
>
> In artikel 3.54a, derde lid, eerste zin, wordt «(100-L/100) deel» vervangen door «((100-L)/100) deel».
>
> **Artikel II**
>
> Deze wet treedt in werking met ingang van 1 januari 2028 en is van toepassing op voortzettingen als bedoeld in artikel 3.54a, eerste lid, van de Wet inkomstenbelasting 2001 die plaatsvinden op of na die datum.

Art. 3.54a lid 3 then begins: "Het bedrag waarmee het vervreemdingsvoordeel wordt verminderd wordt gesteld op ((100-L)/100) deel van de winst [...]". L remains the percentage of the lowest rate of art. 22 Wet Vpb 1969. Reserves already established by the inspector under lid 5 are not recalculated by this proposal.

Lint result: `make lint` passes; all 9 new entries for 2027-01-02 in `docs/cycles/lint.tsv` are OK against `sources/BWBR0011353_2027-01-01_0.xml` and `sources/BWBR0002672_2027-01-01_0.xml`. Art. 3.54a lid 3 exists and contains the replaced words once; art. 3.54a leden 1 and 2 and the related art. 3.65 lid 2 refer to the intended continuation and reserve; art. 14c leden 1 and 2 and art. 22 Wet op de vennootschapsbelasting 1969, which lid 3 cites, exist, and art. 22 has no leden. The amendment inserts no new article, lid or onderdeel.

* `tk_nieuw_qex`: for Marieke the factor is 0,81, lid 3 subtracts € 81.000 and her reserve is +€ 19.500 (**proved in Rocq**).
* `tk_nieuw_is_toelichting`: for every case the proposal gives the reserve computed with the fraction described in the explanatory memorandum (**proved in Rocq**).
* `tk_nieuw_factor_tussen_0_en_1` and `tk_nieuw_lid3_grenzen`: for a rate from 0 to 100 the proposed factor is between 0 and 1, and for a non-negative profit base the reduction is between zero and that base (**proved in Rocq**).
* `tk_nieuw_bij_20_is_2018`: at a rate of 20% the proposal gives the same reserve as the 80% of 2018 (**proved in Rocq**).
* `tk_nieuw_buiten_lid1`: outside lid 1 neither text forms a reserve (**proved in Rocq**).
* `tk_nieuw_behoudt_zonder_grondslag`: when no profit remains after lid 3, third sentence, the current and proposed texts give the same reduction and reserve (**proved in Rocq**).
* `tk_nieuw_verschil`: the calculated proposed reserve minus the calculated literal current reserve is 99/2 times that profit base (**proved in Rocq**).
* `tk_nieuw_negatieve_reserve`: with a transfer gain of € 60.000 and otherwise Marieke's figures, the proposal still gives a negative reserve, −€ 10.500; the literal current text gives −€ 4.960.500 (**proved in Rocq**).

## Refactor

`tk_lid3_met` and `tk_reserve_met` define art. 3.54a leden 1–3 with the factor of lid 3 as an argument. The current text, the fraction described in the explanatory memorandum, the 80% of 2018 and the proposed text are instances of these definitions. `tk_reserve_met_zelfde` (equal reductions give equal reserves) and `tk_lid3_met_nul` (a zero profit base gives a zero reduction) replace repeated unfolding in the Green proofs. `make statements-diff BASE=aa646da` reports all 1025 statements of Green unchanged (1027 now). No existing theorem was renamed.

In `docs/cycles/README.md`, the rows from 2026-12-25 onward, which had been appended below the explanatory text, were moved back to the end of the table.

## What was and wasn't checked

* Parliamentary history: 34 XML documents of Kamerstukken 35 028 (Wet bedrijfsleven 2019), retrieved through the official publications repository, were searched for "3.54a" and "100-L". Nr. 2 (the bill) and nr. B of the Eerste Kamer (the amended bill) contain the same formula; nr. 3, the memorie van toelichting, was read only in the passages around art. 3.54a. Documents of that dossier without an XML file, the debates, later repairing legislation, and the parliamentary history of the original art. 3.54a were not read.
* Case law: two web searches were made. They found copies of the statute, a commentary overview that was not opened, and unrelated judgments. No judgment on the formula was found or read. No case-law database was searched systematically.
* Belastingdienst practice: not checked.
* Later legislation: the latest consolidation in the BWB manifest on 2027-01-02 was Wet IB 2001 2027-01-01_0, in force since that day; the manifest listed no future consolidation. Legislation adopted but not yet consolidated was not checked.
* Second reading: art. 3.54a leden 1–8 were read again in a fresh download of the official 2027-01-01_0 consolidation, byte-identical to the saved file, as was a fresh download of Wet op de vennootschapsbelasting 1969 2027-01-01_0. Leden 4–8 concern the release of the reserve and the inspector's decisions; they are not modelled (**second reading**).
* Provenance: the QEX and the fix are **proved in Rocq**. The statute quotes and the existence of the cited provisions are **second reading**. The description of the alternative reading, the attribution to Stb. 2018, 505, the version history, and the content of the parliamentary explanation are **reading**.

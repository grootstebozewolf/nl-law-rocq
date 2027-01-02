# Cycle 28 (2027-01-02): art. 3.54a lid 3 Wet IB 2001 writes the terugkeerreserve factor as (100-L/100), 99,81 at the 19% corporate tax rate

Stacked on the open cycle-27 PR #31 (branch `cycle/2027-01-01-werkruimte-huurrecht-3-16`), which was still open and unmerged when this cycle started. Base commit `8785bce`.

Selection: the known income-tax findings of the repository (art. 2.10 column III and the arbeidskorting window) were taken by earlier cycles, or are not defects of the statute. No new vacuous provision was taken. This cycle takes the third preference: a wrong result in a provision adjacent to the area already covered. Art. 3.54a concerns business profit, like art. 3.16 of cycle 27.

## Defect in plain language

Art. 3.54a Wet IB 2001 forms a terugkeerreserve when a shareholder continues the enterprise of a dissolved nv or bv as an income-tax entrepreneur (art. 14c Wet op de vennootschapsbelasting 1969). Under lid 2 the reserve is half of the shareholder's transfer gain, after subtracting the amount of lid 3. Lid 3 sets that amount at "(100-L/100) deel" of the corporate profit left out of taxation, where L is the percentage of the lowest corporate tax rate. In 2027, L is 19 (art. 22 Wet Vpb 1969).

With the ordinary precedence of division over subtraction, (100-L/100) = 100 − 0,19 = 99,81. Until the end of 2018, lid 3 used fixed percentages: 65%, 68%, 69%, 76% and finally 80%. The explanatory memorandum of the 2018 act describes the former 80% as 100% minus the lowest corporate tax rate. That description gives ((100-L)/100), which is 0,81 for L = 19.

Marieke dissolves her Dutch BV in 2027 and continues its enterprise; she is its sole shareholder. Her transfer gain is € 120.000 and the corporate profit left out of taxation is € 100.000, none of it subject to a reduction for double taxation. The literal lid 3 subtracts € 9.981.000, and Marieke gets a negative reserve of € 4.930.500. With the fraction described in the memorandum, € 81.000 is subtracted and she gets a positive reserve of € 19.500.

A reader or a court may apply the fraction described in the explanatory memorandum instead of the printed formula. This file and the Red theorem describe the formula as printed.

Defect class: conflicting figures.

Provenance: the results for Marieke and the general difference between the two factors are **proved in Rocq**. The explanation and the alternative reading are **reading**; the statute quotes are **reading** at this stage.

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

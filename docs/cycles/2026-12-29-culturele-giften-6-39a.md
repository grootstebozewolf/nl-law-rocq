# Cycle 24 (2026-12-29): art. 6.39a lid 3 Wet IB 2001 still cites art. 6.39 lid 2 for the partners' maximum on cultural gifts

Stacked on the open cycle-23 PR #27 (branch `cycle/2026-12-28-inkomensverklaring-7-8-lid6`), which was still open and unmerged when this cycle started. Base commit `4050769`.

## Defect in plain language

Art. 6.39 lid 1 Wet IB 2001 limits the deduction of "andere giften" to 10% of the verzamelinkomen before persoonsgebonden aftrek. Art. 6.39a increases the amount of gifts to cultural institutions by 25%, up to € 1.250: lid 1 in general, lid 2 jointly for partners. Art. 6.39a lid 3 raises the 10% maximum by the same increase, and uses "onderscheidenlijk" to pair the two cases.

The sentence names "artikel 6.39, eerste en tweede lid". Until 31 December 2023 art. 6.39 lid 2 was the partner rule. From 1 January 2024 that partner rule is lid 4, and lid 2 is an evidence rule for gifts in kind: above € 10.000 it asks for an independent appraisal or an invoice. Lid 2 states no deduction maximum. The explanatory memorandum calls its € 10.000 an "ondergrens".

For Anna and Bram, partners during all of 2026, with a joint income of € 60.000 and a documented money gift of € 6.000 to a cultural institution, the gift is increased by € 1.250 to € 7.250. Pairing the references gives the partners the lid now cited second, which has no deduction maximum, so their deduction stays at € 6.000. If the increase named for lid 1 also reaches partners, because lid 4 onderdeel a applies lid 1 to them, the deduction is € 6.650. With the numbering of 2023 the same sentence gave € 6.650.

Defect class: reference.

Provenance: the quoted defect itself, that lid 3 names lid 2 and that the partner rule moved to lid 4, is a reading of the statute; the two amounts and their difference are proved in Rocq. The paired reading is a reading, not the only possible reading: the shared reading also has textual support in art. 6.39 lid 4 onderdeel a.

## Statute

Consolidation BWBR0011353 2026-02-21_0:

> **Art. 6.39a lid 3.** Het in artikel 6.39, eerste en tweede lid, bedoelde maximum wordt verhoogd met het bedrag waarmee het bedrag van giften als bedoeld in artikel 6.35 ingevolge het eerste lid, onderscheidenlijk tweede lid, wordt verhoogd.

> **Art. 6.39a lid 2.** Indien de belastingplichtige gedurende het gehele kalenderjaar een partner heeft of voor de toepassing van artikel 2.17 geacht wordt te hebben gehad, wordt de verhoging van 25% toegepast op het gezamenlijke bedrag aan giften aan culturele instellingen, waarbij de verhoging voor de belastingplichtige en zijn partner gezamenlijk op ten hoogste € 1.250 wordt gesteld.

> **Art. 6.39 lid 1.** Andere giften worden in aanmerking genomen voor zover zij met schriftelijke bescheiden kunnen worden gestaafd en voor zover zij samen zowel € 60 als 1% van het verzamelinkomen vóór toepassing van de persoonsgebonden aftrek te boven gaan, en vervolgens tot ten hoogste 10% van het verzamelinkomen vóór toepassing van de persoonsgebonden aftrek.

> **Art. 6.39 lid 2.** Andere giften in natura waarvan de waarde in het economische verkeer in totaal meer bedraagt dan € 10.000 per kalenderjaar, worden voor de toepassing van het eerste lid slechts in aanmerking genomen voor zover die waarde in het economische verkeer volgt uit een onafhankelijk taxatierapport dat of factuur die aan bij ministeriële regeling te stellen regels voldoet.

> **Art. 6.39 lid 4.** Indien de belastingplichtige gedurende het gehele kalenderjaar een partner heeft worden andere giften samengevoegd. Over deze periode geldt: a. voor de toepassing van het eerste lid, in plaats van het verzamelinkomen vóór toepassing van de persoonsgebonden aftrek het gezamenlijke bedrag van de verzamelinkomens van de belastingplichtige en zijn partner vóór toepassing van de persoonsgebonden aftrek; b. voor de toepassing van het tweede lid, in plaats van een bedrag van € 10.000, een bedrag van € 20.000.

Consolidation 2023-07-01_5, in force until 31 December 2023:

> **Art. 6.39 lid 2.** Indien de belastingplichtige gedurende het gehele kalenderjaar een partner heeft worden andere giften samengevoegd. Over deze periode geldt voor de toepassing van het eerste lid, in plaats van het verzamelinkomen vóór toepassing van de persoonsgebonden aftrek het gezamenlijke bedrag van de verzamelinkomens van de belastingplichtige en zijn partner vóór toepassing van de persoonsgebonden aftrek.

## The QEX (`theories/CultureleGiftenVerwijzing.v`)

Anna and Bram are partners during the whole year 2026. Their verzamelinkomens before persoonsgebonden aftrek are € 40.000 and € 20.000. They give € 6.000 in money to a cultural institution, with written evidence.

* `cg_qex_lid2_zonder_maximum`: the second lid named by art. 6.39a lid 3 is now the evidence rule; in 2023 it was the partner rule.
* `cg_qex_gepaard`: under the paired reading the deduction is € 6.000.
* `cg_qex_gedeeld`: under the shared reading the deduction is € 6.650.
* `cg_qex_twee_lezingen`: the two readings differ.
* `cg_qex_2023` and `cg_qex_verschil_met_2023`: under the 2023 numbering the paired reading gives € 6.650, which differs from the current paired reading.

Proved in Rocq.

## Amending act

The wording "artikel 6.39, eerste en tweede lid" of art. 6.39a lid 3 was already present when art. 6.39a was added (present in consolidation 2012-01-01_0, then as lid 2; it became lid 3 on 1 January 2023 by Stb. 2022, 532). The reference became stale through the Wet van 20 december 2023 tot wijziging van enkele belastingwetten en enige andere wetten (Fiscale verzamelwet 2024), Stb. 2023, 498, art. I onderdeel F, signed 20 December 2023, published 27 December 2023, in werking 1 January 2024. Onderdeel F, under 3:

> Onder vernummering van het tweede en derde lid tot vierde en vijfde lid worden twee leden ingevoegd, luidende: [...]

Onderdeel F updated the internal reference in the renumbered art. 6.39 lid 5. It did not amend art. 6.39a. Art. 6.39a has the same text in every consolidation from 2024-01-01_0 through 2026-02-21_0. The Fiscale verzamelwet 2027 (Stb. 2026, 376, art. I) does not amend art. 6.39 or art. 6.39a.

## Proposed amendment (suggested wetswijziging)

> In artikel 6.39a, derde lid, van de Wet inkomstenbelasting 2001 wordt "artikel 6.39, eerste en tweede lid," vervangen door "artikel 6.39, eerste en vierde lid,".

Art. 6.39a lid 3 then reads: "Het in artikel 6.39, eerste en vierde lid, bedoelde maximum wordt verhoogd met het bedrag waarmee het bedrag van giften als bedoeld in artikel 6.35 ingevolge het eerste lid, onderscheidenlijk tweede lid, wordt verhoogd."

The words "het eerste lid, onderscheidenlijk tweede lid" at the end refer to art. 6.39a lid 1 and lid 2 themselves and stay as they are.

Effect (`theories/CultureleGiftenVerwijzingWijziging.v`, proved in Rocq):

* `cg_nieuw_verwijst_naar_partnerlid`: the amended reference names lid 1, which states the maximum, and lid 4, the partner rule.
* `cg_nieuw_qex_anna_bram`: Anna and Bram deduct € 6.650.
* `cg_nieuw_gelijk_2023`: in every modelled case the amended rule gives the result under the 2023 numbering.
* `cg_nieuw_gelijk_gedeeld`: in every modelled case it agrees with the shared reading of the current text.
* `cg_nieuw_zonder_partner`: for a taxpayer without a partner it equals both readings of the current text.
* `cg_nieuw_gelijk_als_lezingen_gelijk`: where the two current readings agree, the amended rule gives that amount.
* `cg_nieuw_maximum`: the amended maximum is 10% of the relevant income plus the cultural gift increase.

Lint (`make lint`, `docs/cycles/lint.tsv`): 6/6 OK for this cycle, 123/123 OK in total.
Art. 6.39a lid 3 exists in 2026-02-21_0 and 2026-01-01_1, and "artikel 6.39, eerste en tweede lid," occurs verbatim once in it. Art. 6.39 lid 1 exists and states the maximum of 10%. Art. 6.39 lid 4 exists, and its onderdeel a applies lid 1 to partners with joint income. Art. 6.39 lid 2 exists and is the evidence rule, which the amendment no longer names. Art. 6.35, retained at the end of the sentence, defines andere giften. No article, lid or onderdeel is inserted or renumbered.

## Refactor

The two versions of art. 6.39 are now instances of `cg_rol_met`, which takes the lid containing the partner rule and the lid containing the evidence rule. `cg_maximum_met` gives the maximum with or without the increase and is used by both readings and, through the paired definition, by the proposed rule. No theorem statement changed: `make statements-diff BASE=994cd92` reports all 971 statements of the Green commit unchanged (971 now).

## What was and was not checked

* Parliamentary history: Kamerstukken II 36 342, nr. 3 (memorie van toelichting) was searched for art. 6.39 and art. 6.39a. The passages found describe the new art. 6.39 lid 2 as an evidence requirement and call its € 10.000 an "ondergrens". The only mention of art. 6.39a is an example about the multiplier. Those passages do not discuss the reference in art. 6.39a lid 3. Other Kamerstukken of the dossier were not read. Case law and Belastingdienst practice were not checked.
* Later legislation: the BWB consolidations up to 2026-02-21_0 and art. I of Stb. 2026, 376 (Fiscale verzamelwet 2027) were checked. Other laws adopted for 2027 were not checked in full.
* Statute quotes: the 2026 quotes were checked with `make quotes` against 2026-02-21_0 and the text was re-read in a fresh download of that consolidation; the 2023 quote was checked against 2023-07-01_5.
* Provenance: the QEX and the fix are proved in Rocq. The statute quotes, the attribution to Stb. 2023, 498 and the lint are second reading. The paired and shared readings and the content of the memorie van toelichting are reading.

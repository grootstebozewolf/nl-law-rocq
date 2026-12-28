# Cycle 23 (2026-12-28): art. 7.8 lid 6 Wet IB 2001, the last sentence keeps words of the repealed delegation on the inkomensverklaring

Stacked on the open cycle-22 PR #26 (branch `cycle/2026-12-27-mia-advies-mkb-3-42a`), which was still open and unmerged when this cycle started. Base commit `dfd58b1`.

## Defect in plain language

Art. 7.8 lid 6 Wet IB 2001 defines the kwalificerende buitenlandse belastingplichtige. Until 2025 the income statement of the tax authority of the residence country was a condition, and an AMvB could set requirements on "de inhoud en de vormgeving van de inkomensverklaring" and could let the statement be omitted for efficiency.

The Fiscale verzamelwet 2026 changed that. The statement is required only "ingeval de inspecteur daarom verzoekt". A new last sentence lets the inspector allow the taxpayer to make plausible in another way that the conditions of the first sentence are met. The delegation to the AMvB was meant to lapse.

The printed last sentence does not stop where the amending act's replacement text stops. After "is voldaan" it continues: "aan de inhoud en de vormgeving van de inkomensverklaring." Those words were the object of the old delegation sentence. The amending instruction replaced the words before them and deleted the clause after them, and did not mention the object itself. The consolidation kept it.

The sentence is therefore not the sentence the amending act wrote. Read as surplus, the leftover words change nothing. Read as attached to "is voldaan", the alternative proof is about content and form of the income statement, and the delegation that could set such requirements is gone. For Lena, a resident of Belgium whose income meets onderdeel a, who is asked for a statement that the Belgian authority does not sign, and who offers other proof that the inspector is willing to accept, the first reading lets her qualify and the second does not.

Defect class: text. The printed sentence contains words that the amending instruction left behind.

## Statute

Consolidation BWBR0011353 2026-02-21_0, art. 7.8 lid 6 (same lid 6 in 2026-01-01_0 and 2026-01-01_1):

> **Art. 7.8 lid 6.** Een kwalificerende buitenlandse belastingplichtige is een persoon die als inwoner van een andere lidstaat van de Europese Unie, een andere staat die partij is bij de Overeenkomst betreffende de Europese Economische Ruimte, Zwitserland of de BES eilanden in de belastingheffing van die andere lidstaat of staat of op de BES eilanden wordt betrokken en: a. van wie het inkomen geheel of nagenoeg geheel in Nederland is onderworpen aan de loonbelasting of inkomstenbelasting, of b. van wie het inkomen tezamen met dat van een belastingplichtige die als zijn partner zou worden aangemerkt indien beide personen binnenlandse belastingplichtigen zouden zijn, geheel of nagenoeg geheel in Nederland is onderworpen aan de loonbelasting en inkomstenbelasting, onder de voorwaarde dat de belastingplichtige een inkomensverklaring van de belastingautoriteit van zijn woonland verstrekt ingeval de inspecteur daarom verzoekt. De inspecteur kan die belastingplichtige na dat verzoek alsnog de mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b, is voldaan aan de inhoud en de vormgeving van de inkomensverklaring.

Consolidation 2025-08-25_2, art. 7.8 lid 6, last two sentences:

> **Art. 7.8 lid 6.** [...] onder de voorwaarde dat de belastingplichtige een inkomensverklaring van de belastingautoriteit van zijn woonland verstrekt. Bij algemene maatregel van bestuur kunnen eisen worden gesteld aan de inhoud en de vormgeving van de inkomensverklaring en kunnen regels worden gesteld op grond waarvan om doelmatigheidsredenen de verklaring achterwege kan blijven.

## The QEX (`theories/InkomensverklaringRestant.v`)

Lena lives in Belgium and is taxed there as a resident. Her income meets onderdeel a. The inspector asks for an inkomensverklaring. The Belgian tax authority does not sign it. Lena offers other documents, and the inspector is willing to let her make the condition plausible in another way.

* `ikv_consolidatie_is_opdracht_plus_restant`: the printed last sentence is the sentence of the amending instruction followed by " aan de inhoud en de vormgeving van de inkomensverklaring".
* `ikv_qex_zin_wijkt_af`: the printed last sentence is not the sentence of the amending instruction.
* `ikv_qex_negeer_kwalificeert`: if the leftover words are ignored, Lena qualifies.
* `ikv_qex_hecht_kwalificeert_niet`: if the leftover words are attached to "is voldaan", and no content-and-form requirements exist, Lena does not qualify.
* `ikv_qex_twee_lezingen`: the two readings differ for Lena.
* `ikv_lezingen_verschillen_alleen_op_alternatieve_route`: under that assumption, the readings differ only where the statement was requested, was not provided, and the alternative route would otherwise succeed.

Proved in Rocq. The attaching reading is a reading, not the only possible reading.

## Amending act

Wet van 4 december 2025 tot wijziging van enkele belastingwetten en enige andere wetten (Fiscale verzamelwet 2026), Stb. 2025, 431, art. I onderdeel N, signed 4 December 2025, published 12 December 2025, in werking 1 January 2026 (art. XVIII lid 1; the BWB bron of art. 7.8 is Stb. 2025, 431, inwerking 2026-01-01):

> In artikel 7.8, zesde lid, wordt «verstrekt. Bij algemene maatregel van bestuur kunnen eisen worden gesteld » vervangen door «verstrekt ingeval de inspecteur daarom verzoekt. De inspecteur kan die belastingplichtige na dat verzoek alsnog de mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b, is voldaan» en vervalt «en kunnen regels worden gesteld op grond waarvan om doelmatigheidsredenen de verklaring achterwege kan blijven».

The quoted string to be replaced ends after "gesteld ". The words "aan de inhoud en de vormgeving van de inkomensverklaring" follow that string and precede the string that lapses. They are neither replaced nor deleted.

A literal application glues "voldaan" to "aan" ("voldaanaan") and leaves a space before the final period. The consolidation prints a space between "voldaan" and "aan", and no space before the period. Both keep the leftover words. See `sources/IB2001_art7.8_lid6_inkomensverklaring_2025-2026.txt`.

The consolidations from 2014-01-01_0 through 2025-08-25_2 have the old second sentence. The leftover appears from 2026-01-01_0. No later consolidation is in the BWB manifest on 2026-12-28. The Fiscale verzamelwet 2027 (Stb. 2026, 376, in werking 1 January 2027) does not mention art. 7.8 or the inkomensverklaring.

## Proposed amendment (suggested wetswijziging)

> In artikel 7.8, zesde lid, van de Wet inkomstenbelasting 2001 vervalt " aan de inhoud en de vormgeving van de inkomensverklaring".

The last sentence of lid 6 then reads: "De inspecteur kan die belastingplichtige na dat verzoek alsnog de mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b, is voldaan."

That is the sentence written in the replacement text of Stb. 2025, 431 art. I onderdeel N. The first sentence of lid 6 is unchanged.

Effect (`theories/InkomensverklaringRestantWijziging.v`, proved in Rocq):

* `ikv_nieuw_zin_is_opdracht`: the amended last sentence is the sentence of the amending instruction.
* `ikv_nieuw_qex_lena`: Lena qualifies.
* `ikv_nieuw_gelijk_negeer`: the amended rule agrees, for every case, with the reading of the current text that ignores the leftover words.
* `ikv_nieuw_gelijk_hecht_buiten_alternatieve_route`: where the alternative route is not reached, it also agrees with the reading that attaches the leftover words.
* `ikv_nieuw_zonder_voorwaarden`: if the residence or income condition fails, the taxpayer does not qualify.
* `ikv_nieuw_zonder_verzoek`: if the inspector does not request the statement, the statement is not required.

Lint (`make lint`, `docs/cycles/lint.tsv`): 5/5 OK for this cycle, 117/117 OK in total.
Art. 7.8 lid 6 exists. The words to be deleted, "aan de inhoud en de vormgeving van de inkomensverklaring", occur verbatim once in lid 6 of 2026-02-21_0 and of 2026-01-01_1. "is voldaan aan de inhoud en de vormgeving van de inkomensverklaring" occurs once, so the deletion leaves "is voldaan." Lid 6 refers to "de eerste zin, aanhef en onderdelen a of b"; onderdelen a and b of lid 6 exist. Lid 7 exists and refers to "het zesde lid". No article, lid or onderdeel is inserted or renumbered. The leading space in the quoted deletion is the space before "aan"; it is not part of the lint anchor.

## Refactor

The two readings and the proposed rule are now instances of one scheme,
`ikv_met`, in `theories/InkomensverklaringRestant.v`. Its parameter
`route_open` says whether the alternative route of the last sentence can
succeed. The reading that ignores the leftover words, and the proposed
lid 6 in `theories/InkomensverklaringRestantWijziging.v`, are the instance
with `route_open = true`. The reading that attaches the leftover words is
the instance whose `route_open` is whether content-and-form requirements
exist. No theorem statement changed: `make statements-diff BASE=5a7634e`
reports all 958 statements of the Green commit unchanged (958 now).

## What was and was not checked

* Parliamentary history: Kamerstukken II 2024/25, 36 735, nr. 3 (memorie van toelichting) and nr. 4 (advies Afdeling advisering Raad van State) were read on the inkomensverklaring. The MvT says the statement is no longer a precondition unless the inspector asks, that the inspector may allow other proof that the conditions of the KBB scheme are met, and that the delegation and the provision based on it lapse. It does not discuss the leftover words. Other Kamerstukken of the dossier were not read in full. Case law was not checked.
* Belastingdienst practice on the leftover words was not checked.
* Statute quotes: the 2026 lid 6 quote is verbatim in consolidation 2026-02-21_0; the 2025 quote is verbatim in consolidation 2025-08-25_2 (`make quotes`).
* Provenance: the QEX and the fix are proved in Rocq; the attaching reading of the leftover words, the amending act, and the parliamentary explanation are reading; the statute quotes, the comparison of the amending instruction with the consolidation, and the lint are second reading.

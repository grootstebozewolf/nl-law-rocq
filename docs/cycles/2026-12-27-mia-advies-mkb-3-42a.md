# Cycle 22 (2026-12-27): art. 3.42a lid 5 Wet IB 2001, the SME test for milieu-advies costs cites a regulation that is not in force

Stacked on the open cycle-21 PR #25 (branch `cycle/2026-12-26-lijfrente-waardeaangroei-3-127`).

## Defect in plain language

Art. 3.42a lid 4 Wet IB 2001 lets an entrepreneur who chooses to do so count
the costs of a qualifying milieu-advies as part of the investment costs of a
milieu-investering. Lid 5 then says that lid 4 applies only if the advice
concerns "een kleine of middelgrote onderneming als bedoeld in bijlage I van
Verordening EG nr. 70/2001".

Regulation (EC) No 70/2001 is not in force. EUR-Lex records its legal force
as "Not in force", and its art. 10(1) says it applies until 30 June 2008.
Regulation (EC) No 800/2008 art. 43 provided that references to Regulation
70/2001 were to be construed as references to Regulation 800/2008, but
Regulation 800/2008 itself ceased to apply on 30 June 2014 and was repealed
by Regulation (EU) No 651/2014. Arts. 57 to 59 of Regulation 651/2014 do not
say that references to Regulation 70/2001 are references to Regulation
651/2014. The Wet IB 2001 still cites "70/2001".

Read strictly, a regulation that is not in force has no annex I that can be
applied to a 2026 investment. Lid 5 then fails for every enterprise, and
lid 4 never adds the advice costs. Read widely, the historical annex, or
annex I of the successor regulation, still supplies the SME test. The text
does not choose. For Noor, a small entrepreneur with a € 50.000
milieu-investering and € 2.000 of qualifying advice, the strict reading
keeps the grondslag at € 50.000 and the wide reading makes it € 52.000.

Defect class: reference. Lid 5 refers to annex I of a regulation that is
not in force.

## Statute (BWBR0011353, consolidation 2026-02-21_0; same text 2026-01-01_1)

> **Art. 3.42a lid 4.** Onder de aanschaffings- of voortbrengingskosten ter zake van een milieu-investering als bedoeld in het eerste lid, worden, indien de ondernemer daarvoor bij de aangifte kiest, tevens begrepen de kosten van een advies ter zake van: a. vermindering van emissies, veroorzaakt door bestaande en toekomstige activiteiten in een door de onderneming beheerd, bestaand object; b. het ontwikkelen en aanpassen van processen en producten die leiden tot een vermindering van de belasting van het milieu; mits dat advies op de aangewezen investering of mede op de aangewezen investering betrekking heeft en voldoet aan bij ministeriële regeling te stellen eisen.

> **Art. 3.42a lid 5.** Het vierde lid is slechts van toepassing indien het advies betrekking heeft op een kleine of middelgrote onderneming als bedoeld in bijlage I van Verordening EG nr. 70/2001.

Second reading of the consolidation 2026-02-21_0: lid 5 contains
"bijlage I van Verordening EG nr. 70/2001" once. No other article of the
Act contains "70/2001". The same lid 5 wording stands in the consolidations
2002-09-26_0, 2008-01-01_0, 2009-01-01_0, 2014-01-01_0 and 2015-01-01_0
(reading of the extract).

## The QEX (`theories/MiaAdviesMkb.v`)

Noor runs a small enterprise. In 2026 she invests € 50.000 in a qualifying
milieu-investering, pays € 2.000 for a milieu-advies that meets lid 4, and
chooses lid 4. She meets annex I of the historical regulation and of the
successor regulation.

Abstractions, stated: whether an enterprise meets annex I of a named
instrument is an input; the annex is not encoded. Whether the investment
qualifies, whether Noor chooses lid 4, and whether the advice meets the
ministerial eisen are inputs. Whether Regulation 70/2001 is in force is a
reading of EUR-Lex, recorded as false for 2026. Amounts in cents. The MIA
percentage of lid 3 is not needed: the QEX is about whether the advice
costs enter the investment costs at all.

* `mia_qex_strikt_lid5_faalt`: under the strict reading, lid 5 fails.
* `mia_qex_strikt_grondslag`: the grondslag stays € 50.000.
* `mia_qex_ruim_grondslag`: under the wide reading, the grondslag is € 52.000.
* `mia_qex_twee_grondslagen`: the two readings differ.
* `mia_lid5_strikt_vacuous`: under the strict reading, lid 5 fails for every enterprise.
* `mia_strikt_advies_nooit_erbij`: under the strict reading, lid 4 never adds advice costs.

All proved in Rocq, closed under the global context.

## Amending act

* The citation was inserted by the Wet van 14 december 2001, Stb. 2001, 642, art. I onderdeel D (Belastingplan 2002-III Natuur, milieu en vervoer): "Het vierde lid is slechts van toepassing indien het advies betrekking heeft op een kleine of middelgrote onderneming als bedoeld in bijlage I van Verordening EG nr. 70/2001." In werking 25 September 2002 (Besluit van 10 september 2002, Stb. 2002, 477, art. I). At that date Regulation 70/2001 was in force.
* No later Dutch amending act replaced "70/2001". The consolidations from 2002-09-26_0 through 2026-02-21_0 keep the same lid 5 sentence.
* The mismatch dates from 30 June 2008, when Regulation 70/2001 ceased to apply. That is an expiry of the cited EU instrument, not a later wijzigingswet of the Wet IB 2001. Regulation 800/2008 art. 43 redirected references to Regulation 70/2001 until 30 June 2014. After that date no EU instrument in the chain examined here redirects a reference to Regulation 70/2001.

So the defective wording was introduced by Stb. 2001, 642 (14 december 2001) and became a citation of an instrument that is not in force on 30 June 2008. No Dutch wijzigingswet introduced the expiry.

## Proposed amendment (suggested wetswijziging)

> In artikel 3.42a, vijfde lid, van de Wet inkomstenbelasting 2001 wordt "bijlage I van Verordening EG nr. 70/2001" vervangen door "bijlage I van Verordening (EU) nr. 651/2014".

Lid 5 then reads: "Het vierde lid is slechts van toepassing indien het advies
betrekking heeft op een kleine of middelgrote onderneming als bedoeld in
bijlage I van Verordening (EU) nr. 651/2014."

Regulation 651/2014 is in force on 27 December 2026. Its consolidated
art. 59 says it applies until 31 December 2026, so a later amendment will
have to keep the citation current if that regulation is replaced. Annex I
of Regulation 651/2014 uses the same headline SME thresholds as the last
annex I of Regulation 70/2001 (fewer than 250 persons, turnover not
exceeding EUR 50 million and/or balance-sheet total not exceeding EUR 43
million). Whether a given enterprise meets the annex stays an input.

Effect (`theories/MiaAdviesMkbWijziging.v`, proved in Rocq):

* `mia_nieuw_qex_lid5`: Noor passes the proposed lid 5.
* `mia_nieuw_qex_grondslag`: her grondslag is € 52.000.
* `mia_nieuw_gelijk_ruim`: the proposed lid 5 agrees with the wide reading of the current text.
* `mia_nieuw_grondslag_gelijk_ruim`: the grondslag agrees with that wide reading for every enterprise, choice, investment and advice amount.
* `mia_nieuw_geen_mkb`: if the enterprise is not an SME, the advice costs stay out.
* `mia_nieuw_zonder_lid4`: if the other conditions of lid 4 fail, the advice costs stay out.
* `mia_nieuw_investering_blijft`: the grondslag remains the investment plus the advice costs that lid 4 adds.

Lint (`make lint`, `docs/cycles/lint.tsv`): 7/7 OK for this cycle, 112/112 OK in total.
Art. 3.42a lid 5 exists, and the replaced words "bijlage I van Verordening
EG nr. 70/2001" occur verbatim once in it (2026-01-01_1 and 2026-02-21_0).
The words "kleine of middelgrote onderneming" occur once in lid 5. Lid 4
exists, and "tevens begrepen de kosten van een advies" occurs once in it.
Lid 5 cites "Het vierde lid", which exists. The inserted citation of
Regulation 651/2014 is not an article of the Wet IB 2001; its being in
force is a reading of EUR-Lex. No article, lid or onderdeel is inserted or
renumbered.

## Refactor

Lid 5 is now a schema, `mia_lid5_met`, in `theories/MiaAdviesMkb.v`. The
parameter `eis_in_werking` says whether the cited instrument must still be
in force. The strict reading of the current text is the instance that
requires Regulation 70/2001 to be in force. The wide reading is the
instance that does not ask that question. The proposed lid 5 in
`theories/MiaAdviesMkbWijziging.v` is the instance that requires Regulation
651/2014 to be in force. No theorem statement changed: `make statements-diff
BASE=3988cb3` reports all 944 statements of the Green commit unchanged
(944 now).

## What was and was not checked

* Parliamentary history: Stb. 2001, 642 art. I onderdeel D, Stb. 2002, 477 and its nota van toelichting were read. The memorie van toelichting of Belastingplan 2002-III (Kamerstukken II 2001/02, 28 014, nr. 3) was not re-read beyond the sentence quoted in that nota. Case law was not checked.
* Belastingdienst and RVO practice on which SME definition is used for milieu-advies costs was not checked. The Meldingsregeling milieu-investeringsaftrek 2001 art. 3a was read: it sets content rules for the advice and does not replace the citation of Regulation 70/2001.
* EUR-Lex status of Regulations 70/2001, 800/2008 and 651/2014 was read. The full annexes were not encoded.
* Statute quotes: checked against the official XML (see below).
* Provenance: the QEX and the fix are proved in Rocq; the expiry dates, the successor regulations and the amending acts are reading; the phrases of lid 4 and lid 5, the quotes and the lint are second reading.

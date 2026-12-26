# Cycle 21 (2026-12-26): art. 3.127 lid 6 Wet IB 2001, the delegation for the "waardeaangroei" points at a lid 4 that no longer names one

Stacked on the open cycle-20 PR #24 (branch `cycle/2026-12-25-kia-afbouw-3-41`).

## Defect in plain language

Art. 3.127 lid 6 Wet IB 2001 orders that rules be set by algemene maatregel
van bestuur for determining "de in het vierde lid, bedoelde waardeaangroei
van pensioenaanspraken" and for providing information about it. The fourth
lid it cites no longer determines anything from a waardeaangroei or an
aangroei. Since 1 January 2024, lid 4 sets the vermindering in verband met de
opbouw van pensioenaanspraken at the premiums paid in the preceding year.
The word "aangroei" does not occur in the current lid 4. "Waardeaangroei"
occurs in the Act only in lid 6 (reading of the consolidation 2026-02-21_0).

So the delegation names, as its object, a quantity that the cited lid does
not contain. The vermindering itself is still determined by lid 4, so a
taxpayer still gets a jaarruimte. What fails is the step of lid 6: the rules
it requires cannot be rules for determining a waardeaangroei of lid 4,
because lid 4 has none.

Until 31 December 2023, lid 4 set the vermindering at "6,27 keer de [...]
aangroei van het bedrag van de jaarlijkse uitkeringen", and the delegation
(then the eighth lid, from 1 July 2023 the sixth) named "de in het vierde
lid, onderdeel a, bedoelde waardeaangroei". Art. 10a.25 lid 1 still applies
that old lid 6, "zoals deze luidden op 31 december 2023", to taxpayers who
keep accruing pension under the old norms, and for them lid 4 is the old
aangroei rule. The current lid 6, for the current lid 4, was not brought
into line.

Defect class: reference. Lid 6 refers to a quantity "bedoeld" in lid 4 that
lid 4 does not name.

## Statute (BWBR0011353, consolidation 2026-02-21_0; same text 2026-01-01_1)

> **Art. 3.127 lid 1.** Indien de belastingplichtige bij de aanvang van het kalenderjaar nog niet de leeftijd heeft bereikt die vijf jaar hoger is dan de pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van de Algemene Ouderdomswet, kan hij, vanwege een pensioentekort in het voorafgaande kalenderjaar, premies voor lijfrenten als bedoeld in artikel 3.124, eerste lid, onderdeel a, in aanmerking nemen tot een gezamenlijk bedrag van ten hoogste 30% van de premiegrondslag, waarbij op de uitkomst van deze berekening nog in aftrek komt de volgens het vierde lid bepaalde vermindering in verband met de opbouw van pensioenaanspraken.

> **Art. 3.127 lid 4.** Voor de toepassing van het eerste lid wordt de vermindering in verband met de opbouw van pensioenaanspraken gesteld op: het gezamenlijke bedrag van de in het voorafgaande kalenderjaar in pensioenregelingen van de belastingplichtige ingelegde premies voor ouderdomspensioen en partnerpensioen bij overlijden op of na pensioendatum als bedoeld in artikel 18a, eerste lid, van de Wet op de loonbelasting 1964, voor zover deze ingelegde premies het gevolg zijn van de toeneming van de diensttijd in dat kalenderjaar, exclusief de premie voor een compensatie als bedoeld in artikel 38s van de Wet op de loonbelasting 1964, vermeerderd met het gezamenlijke bedrag van de door de belastingplichtige in het voorafgaande kalenderjaar voor een nettopensioen als bedoeld in artikel 5.17 betaalde of verrekende premies, gedeeld door de nettofactor, bedoeld in artikel 5.16, vierde lid.

> **Art. 3.127 lid 6.** Bij algemene maatregel van bestuur worden regels gesteld met betrekking tot de bepaling van de in het vierde lid, bedoelde waardeaangroei van pensioenaanspraken en de verstrekking van informatie daaromtrent.

> **Artikel 10a.25 lid 1.** [...] Voor de toepassing van de eerste zin blijven artikel 3.127, zesde lid, alsmede de daarop gebaseerde bepalingen zoals deze luidden op 31 december 2023, van toepassing. [...]

Second reading of the consolidation 2026-02-21_0: lid 4 contains
"vermindering in verband met de opbouw van pensioenaanspraken" and
"ingelegde premies", and does not contain "aangroei". Lid 6 contains
"waardeaangroei". No other article of the Act contains "waardeaangroei".
The Uitvoeringsregeling inkomstenbelasting 2001 (BWBR0012031, consolidation
2026-01-17_0) contains neither "waardeaangroei" nor "3.127" (reading).

## The QEX (`theories/LijfrenteWaardeaangroei.v`)

Sanne builds up pension and wants to know her jaarruimte for
lijfrentepremies. In the preceding year € 4.000 of premiums counted by lid 4
were paid into her pension scheme, and no nettopensioen premiums.

Abstractions, stated: a lid is represented by the list of the quantities it
names, as phrases of its text, and "bedoeld in" a lid holds when the named
quantity is in that list. The lists are a reading of the XML. The
vermindering of lid 4 is the sum of the premiums it counts; nettopensioen
premiums are an input already divided by the nettofactor. Amounts in cents.
Not modelled: the AMvB itself, and whether a reader could take
"waardeaangroei" to mean the premiums.

* `lw_qex_sanne_vermindering`: lid 4 sets Sanne's vermindering at € 4.000.
* `lw_qex_lid6_zonder_object`: the quantity lid 6 delegates rules for is not in lid 4.
* `lw_qex_waardeaangroei_niet_in_lid4`: lid 4 names neither "waardeaangroei" nor "aangroei".
* `lw_lid6_object_in_lid4_2023`: under lid 4 as it read on 31 December 2023, the delegation did have an object, the aangroei.

All proved in Rocq, closed under the global context.

## Amending act

* The delegation wording "waardeaangroei" is older than the mismatch. In the consolidation 2022-01-01_5 it stood in the eighth lid and named "de in het vierde lid, onderdeel a, bedoelde waardeaangroei", while lid 4 onderdeel a used the aangroei formula. Which act first used "waardeaangroei" was not traced before 2022.
* Wet toekomst pensioenen, Wet van 3 juni 2023, Stb. 2023, 216, art. II onderdeel E.4: "Het zesde en zevende lid vervallen, onder vernummering van het achtste lid tot zesde lid." In werking 1 July 2023, with terugwerkende kracht to 1 January 2023 (Besluit van 22 juni 2023, Stb. 2023, 218, art. 1 onderdeel c).
* The same Act, art. II onderdeel F, replaced "6,27 keer de aan het voorafgaande kalenderjaar toe te rekenen aangroei [...]" in "artikel 3.127, vierde lid, onderdeel a" by the premiums. In werking 1 January 2024 (Stb. 2023, 218, art. 1 onderdeel d). This is the change that removed the aangroei from lid 4.
* Eindejaarsregeling 2023, Regeling van de Staatssecretaris van Financiën van 15 december 2023, Stcrt. 2023, 34571, art. I onderdeel A: "In artikel 3.127, zesde lid, vervalt 'onderdeel a,'." In werking 1 January 2024, terugwerkend to 1 January 2023 (art. XXIX). Its art. XXVIII deleted "onderdeel a," from art. II onderdeel F of the Wet toekomst pensioenen. Neither touched "waardeaangroei". From the consolidation 2024-01-01_5, lid 6 reads "de in het vierde lid, bedoelde waardeaangroei".
* Fiscale verzamelwet 2026, Wet van 4 december 2025, Stb. 2025, 431, art. I onderdeel I, changed the wording of lid 4 ("partnerpensioen bij overlijden op of na pensioendatum [...]") and left lid 6 unchanged.

So the mismatch dates from 1 January 2024, when art. II onderdeel F of the
Wet toekomst pensioenen (Stb. 2023, 216, 3 juni 2023) replaced the aangroei
in lid 4, while lid 6 kept "waardeaangroei". The renumbering that made the
delegation the sixth lid is art. II onderdeel E.4 of the same Act (in
werking 1 July 2023). The later deletion of "onderdeel a," by Stcrt. 2023,
34571 did not repair the reference (reading of the publications and the
consolidations in the source extract).

## Proposed amendment (suggested wetswijziging)

> In artikel 3.127, zesde lid, van de Wet inkomstenbelasting 2001 wordt "waardeaangroei van pensioenaanspraken" vervangen door "vermindering in verband met de opbouw van pensioenaanspraken".

Lid 6 then reads: "Bij algemene maatregel van bestuur worden regels gesteld
met betrekking tot de bepaling van de in het vierde lid, bedoelde
vermindering in verband met de opbouw van pensioenaanspraken en de
verstrekking van informatie daaromtrent."

Lid 4 says "wordt de vermindering in verband met de opbouw van
pensioenaanspraken gesteld op", so the quantity that lid 6 calls "in het
vierde lid, bedoelde" is named by lid 4. Lid 4 is not amended. The stray
comma in "het vierde lid, bedoelde" is left as it is. The old lid 6 that
art. 10a.25 lid 1 keeps for transitional cases is not amended.

Effect (`theories/LijfrenteWaardeaangroeiWijziging.v`, proved in Rocq):

* `lw_nieuw_lid6_object_in_lid4`: the quantity named by the proposed lid 6 is in lid 4.
* `lw_huidig_lid6_object_niet_in_lid4`: the quantity named by the current lid 6 is not.
* `lw_nieuw_sanne_vermindering`: Sanne's vermindering is still € 4.000.
* `lw_nieuw_vermindering_ongewijzigd`: for every amount of premiums, the vermindering is the same sum as under the current lid 4.
* `lw_overgang_lid6_object_in_lid4_2023`: the old lid 6 kept by art. 10a.25 still has its object in the old lid 4.

Lint (`make lint`, `docs/cycles/lint.tsv`): 6/6 OK for this cycle, 105/105 OK in total.
Art. 3.127 lid 6 exists, and the replaced words "waardeaangroei van
pensioenaanspraken" occur verbatim once in it (2026-01-01_1 and
2026-02-21_0). Art. 3.127 lid 4 exists, and the inserted words
"vermindering in verband met de opbouw van pensioenaanspraken" occur
verbatim once in it, in both consolidations. The cross-reference "vierde
lid" in lid 6 occurs once and points at lid 4, which exists. No article,
lid or onderdeel is inserted or renumbered.

## Refactor

The test whether a lid names a quantity was written as `lw_bevat` in both
files: `lw_object_in` in `theories/LijfrenteWaardeaangroei.v` tested the
current object and the older word "aangroei", and `lw_object_nieuw_in` in
`theories/LijfrenteWaardeaangroeiWijziging.v` tested the proposed object.
Both now go through one definition, `lw_noemt`, in the Red file. The current
test also goes through `lw_noemt_of_aangroei`, which adds the older word
"aangroei" to the named object; the proposed test uses `lw_noemt` alone,
because the proposed object is named by lid 4 in its own words. The comment
of `lw_object_in` was moved back directly above that definition. No theorem
statement changed: `make statements-diff BASE=e91ff87` reports all 930
statements of the Green commit unchanged (930 now).

## What was and was not checked

* Parliamentary history: the texts of the amending acts and the inwerkingtredingsbesluit were read. The memorie van toelichting of the Wet toekomst pensioenen and the toelichting of the Eindejaarsregeling 2023 were not checked for why "waardeaangroei" was kept.
* Case law and Belastingdienst practice on art. 3.127 lid 6 were not checked.
* Statute quotes: checked against the official XML (see below).
* Provenance: the QEX and the fix are proved in Rocq; the history, the amending acts and the absence of "waardeaangroei" from the uitvoeringsregeling are reading; the phrases of lid 4 and lid 6, the quotes and the lint are second reading.

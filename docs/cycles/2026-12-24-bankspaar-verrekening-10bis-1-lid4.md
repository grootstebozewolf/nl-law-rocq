# Cycle 19 (2026-12-24): art. 10bis.1 lid 4 and art. 10bis.2 lid 6 Wet IB 2001 condition each other

Base: stacked on PR #22 (`cycle/2026-12-23-zelfstandigenaftrek-aow-3-76`), itself stacked on #21, #19, #18, #17.

## Defect in plain language

When a bank fails, art. 3:265d Wet op het financieel toezicht sets off a
spaarrekening eigen woning (SEW, the "bankspaar" account) against the
eigenwoningschuld. Art. 10bis.1 lid 4 lets the taxpayer restore the old
situation: a new debt incurred up to the end of the next calendar year is
deemed incurred for an eigen woning, but only if in samenhang with it a
replacement SEW "als bedoeld in artikel 10bis.2, zesde lid" is opened.
Art. 10bis.2 lid 6 treats the replacement account as a continuation of the
old SEW, but only "mits ... een schuld wordt aangegaan als bedoeld in
artikel 10bis.1, vierde lid". Each provision applies only if the other
applies. If "als bedoeld in" is read as referring to the legal consequence
of the other provision, both "both apply" and "neither applies" satisfy the
text: a taxpayer who restored debt and account in time gets no determined
answer. If it is read as pointing at the situation described in the other
provision, both apply, as the memorie van toelichting intends. The text
does not choose.

Defect class: **circular definition**.

## Statute (BWBR0011353, consolidation 2026-01-01_1; same text 2026-02-21_0)

> **Art. 10bis.1 lid 4.** Indien na een verrekening op grond van artikel 3:265d van de Wet op het financieel toezicht van een spaarrekening eigen woning met een eigenwoningschuld, uiterlijk het kalenderjaar volgend op het jaar waarin de verrekening heeft plaatsgevonden opnieuw een schuld wordt aangegaan, wordt deze opnieuw aangegane schuld tot het beloop van die verrekening geacht te zijn aangegaan in verband met een eigen woning. De eerste zin vindt alleen toepassing voor zover in samenhang met de opnieuw aangegane schuld weer een spaarrekening eigen woning wordt geopend als bedoeld in artikel 10bis.2, zesde lid.

> **Art. 10bis.2 lid 6.** In geval van verrekening op grond van artikel 3:265d van de Wet op het financieel toezicht van een spaarrekening eigen woning met een eigenwoningschuld wordt, indien uiterlijk het kalenderjaar volgend op het jaar waarin de verrekening heeft plaatsgevonden een vervangende spaarrekening wordt aangegaan, deze nieuwe spaarrekening tot het beloop van die verrekening aangemerkt als voortzetting van de voorgaande spaarrekening eigen woning, mits in samenhang met die spaarrekening weer een schuld wordt aangegaan als bedoeld in artikel 10bis.1, vierde lid.

> **Art. 10bis.9 lid 3.** Indien na verrekening op grond van artikel 3:265d van de Wet op het financieel toezicht van een spaarrekening eigen woning met een eigenwoningschuld uiterlijk het kalenderjaar volgend op het jaar waarin de verrekening heeft plaatsgehad opnieuw een schuld is aangegaan als bedoeld in artikel 10bis.1, vierde lid, wordt in de tussenliggende periode voor de toepassing van artikel 3.119aa tot het beloop van de verrekening geacht geen sprake te zijn van een vervreemding.

Version history: `sources/IB2001_art10bis.1_lid4_10bis.2_lid6_bankspaar_2013-2026.txt`.

## The QEX (`theories/BankspaarVerrekening.v`)

Noor: her bank fails in March 2025; under art. 3:265d Wft her spaarrekening
eigen woning (€ 40.000) is set off against her eigenwoningschuld. In
September 2025 she opens a replacement spaarrekening eigen woning and takes
out a new debt of € 40.000 in connection with it, in time and in samenhang.

* `qex_10bis_twee_uitkomsten`: both (lid 4 applies, lid 6 applies) and (neither applies) satisfy the current text for Noor.
* `qex_10bis_precies_twee`: no other outcome does; in particular no mixed outcome.
* `qex_10bis_beschrijvend`: the descriptive reading gives Noor the restoration.
* `bs_huidig_niet_eenduidig`: the current text does not determine one outcome for every case.
* `bs_twee_uitkomsten_bij_feiten`: whenever the factual conditions hold, both outcomes are consistent.
* `bs_geen_feiten_eenduidig`, `qex_10bis_zonder_rekening`: if a factual condition fails (e.g. no replacement account), the text decides: neither applies.

Abstractions: the set-off under art. 3:265d Wft, the new debt and the
replacement account within the statutory period, and "in samenhang" are
input booleans. Amounts ("tot het beloop van die verrekening") are not
modelled; the question is whether the provisions apply at all. Art. 10bis.9
lid 3, which refers to a debt "als bedoeld in artikel 10bis.1, vierde lid",
is not modelled separately; it inherits whichever reading is taken.

## Amending act

Art. 10bis.1 lid 4 (inserted) and art. 10bis.2 lid 6 and art. 10bis.9 lid 3
(added) were introduced together by the **Wet maatregelen woningmarkt 2014 II**,
**Stb. 2013, 583**, Wet van 18 december 2013, art. 3.3 onderdelen A, B and D
(Kamerstukken 33 819; the text is identical to the earlier bill 33 756),
in werking **2014-01-01** (BWB bron and inwerking of all three articles in
the 2014-01-01_0 consolidation; the Staatsblad's own inwerkingtreding clause
starts "Deze wet treedt in werking met ingang van 1 januari 2014"). The
wording of the mutual references is unchanged since; Stb. 2021, 652 (in
werking 2022-01-01) only changed "De eerste volzin" to "De eerste zin" in
lid 4. Proved: not applicable. Reading of the Staatsblad text: second reading.

The memorie van toelichting (Kamerstukken II 2013/14, 33 756, nr. 3, toelichting
on art. 3.3 onderdelen A and B) says the taxpayer may restore the situation
before the set-off, "Voorwaarde is wel dat het herstel van de oude situatie
uiterlijk het kalenderjaar volgend op het kalenderjaar van de verrekening
gebeurd is. Er dient dus uiterlijk in het eerstgenoemde kalenderjaar ook een
vervangende spaarrekening eigen woning te zijn geopend." It describes the
condition as factual. Reading.

## Proposed amendment (suggested wetswijziging)

> In artikel 10bis.1, vierde lid, tweede zin, van de Wet inkomstenbelasting 2001 vervallen de woorden "als bedoeld in artikel 10bis.2, zesde lid".

The second sentence then reads: "De eerste zin vindt alleen toepassing voor
zover in samenhang met de opnieuw aangegane schuld weer een spaarrekening
eigen woning wordt geopend." Lid 4 then turns on the facts only. Lid 6 is
unchanged; its reference to a debt "als bedoeld in artikel 10bis.1, vierde
lid" now points at a lid 4 decided by the facts, and so does art. 10bis.9 lid 3.

Effect (`theories/BankspaarVerrekeningWijziging.v`, proved in Rocq):

* `bs_nieuw_qex`: for Noor both provisions apply; (neither applies) is no longer consistent.
* `bs_nieuw_eenduidig`, `bs_nieuw_consistent`: exactly one outcome in every case, and it is consistent.
* `bs_nieuw_gelijk_geen_feiten`: where the current text already decides (a factual condition fails), the outcome is unchanged.
* `bs_nieuw_gelijk_beschrijvend`: everywhere equal to the descriptive reading of the current text.
* `bs_nieuw_consistent_huidig`: always one of the outcomes consistent with the current text.
* `bs_nieuw_qex_zonder_rekening`: without a replacement account nothing applies.

Lint (`make lint`, `docs/cycles/lint.tsv`): 4/4 OK. Art. 10bis.1 lid 4 exists and
the deleted words "wordt geopend als bedoeld in artikel 10bis.2, zesde lid"
occur verbatim once (2026-01-01_1 and 2026-02-21_0); art. 10bis.2 lid 6 and
art. 10bis.9 lid 3 exist and their references "als bedoeld in artikel 10bis.1,
vierde lid" occur verbatim once and still point at the amended lid 4. No
article, lid or onderdeel is inserted or renumbered.

## Refactor

The current and the proposed text now share one consistency predicate in
`theories/BankspaarVerrekening.v`: `bs_consistent_met kruis h u`, where
`kruis = true` makes lid 4 depend on lid 6 (current text) and `kruis = false`
makes lid 4 depend on the facts only (proposed text); lid 6 is the same in
both. `bs_lid6_nieuw` and `bs_consistent_nieuw` in the Green file are defined
through it, and `bs_consistent_huidig_met` records that the current
consistency is the `kruis = true` instance. No existing theorem statement
changed: `make statements-diff BASE=6a2cf61` reports all 899 statements of
the Green commit unchanged (900 now, the new lemma).

## What was and was not checked

* Parliamentary history: the memorie van toelichting of bill 33 756
  (Kamerstukken II 2013/14, 33 756, nr. 3) was read for art. 3.3 onderdelen A
  and B; the MvT of 33 819 (nr. 3) says that bill has the same content. The
  other Kamerstukken of 33 756 and 33 819, the Handelingen and the Raad van
  State advice were not checked for this point.
* Case law and Belastingdienst practice on art. 10bis.1 lid 4 and art. 10bis.2
  lid 6 were not checked.
* Statute quotes: `make quotes` reports "artikel 10bis not in ..." because
  its article-number pattern does not accept "bis"; the three quotes were
  checked verbatim by a separate script against 2026-01-01_1 and
  2026-02-21_0, ignoring the space the XML puts before a period or comma
  after a cross-reference (second reading).
* Provenance: the two consistent outcomes and the fix are proved in Rocq;
  the descriptive reading and the MvT are reading; statute quotes, lint and
  the Staatsblad text are second reading.

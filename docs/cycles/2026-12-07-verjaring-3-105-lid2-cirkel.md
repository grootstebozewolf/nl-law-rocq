# Cycle 2026-12-07: BW 3:105 lid 2 and 3:125 lid 2 decide each other

Stacked on PR #1 (`feat/bezit-3-107`). Statute text: official consolidated
XML of BW Boek 3, BWBR0005291 version 2025-07-01_0 (`sources/`).

## Read: the defect in plain language

Someone who has possessed a good for twenty years without being entitled to
it becomes owner when the owner's claim prescribes (art. 3:105 lid 1). If he
lost the good involuntarily shortly before that date, lid 2 still treats him
as "the" possessor on that date, provided he gets it back within the year or
through a lawsuit brought within the year.

The usual lawsuit for that is the possessory action of art. 3:125. That
action is dismissed when the defendant has "een beter recht tot het houden"
(lid 2), unless the defendant used force or secrecy. And the defendant (say a
finder) who holds the good on the completion date may have exactly such a
better right: under 3:105 lid 1 *he* became owner on that date.

So the two provisions decide each other:

* 3:105 lid 2 applies only if the 3:125 claim succeeds;
* the 3:125 claim succeeds only if 3:105 lid 2 applies (otherwise the
  defendant owns the good and wins under 3:125 lid 2).

Both "the old possessor wins and becomes owner" and "the finder wins and
becomes owner" satisfy every condition of the text. The statute gives no
rule that picks one. This is a step that fails: for a realistic case the law
has two self-consistent answers instead of one. It bites exactly when the
good was lost without force or secrecy (lost and found, taken openly) and the
claim is brought in time. With force or secrecy the "tenzij" of 3:125 lid 2
breaks the circle and the answer is unique.

Not a modelling artefact: the encoding contains only the conditions of the
two articles, and the only abstraction that matters ("beter recht tot het
houden" between the two parties = who acquired under 3:105, or an
independent better right given as input) is the one the text itself invites.
Interpretation may resolve it (e.g. by reading lid 2 as taking precedence);
that is a choice the text does not make. I did not check the literature or
case law on this point.

## Statute

> **Art. 3:105** 1. Hij die een goed bezit op het tijdstip waarop de
> verjaring van de rechtsvordering strekkende tot beëindiging van het bezit
> wordt voltooid, verkrijgt dat goed, ook al was zijn bezit niet te goeder
> trouw.
> 2. Heeft iemand vóór dat tijdstip het bezit onvrijwillig verloren, maar het
> na dat tijdstip, mits binnen het jaar na het bezitsverlies of uit hoofde
> van een binnen dat jaar ingestelde rechtsvordering, terugverkregen, dan
> wordt hij als de bezitter op het in het vorige lid aangegeven tijdstip
> aangemerkt.

> **Art. 3:125** 1. Hij die het bezit van een goed heeft verkregen, kan op
> grond van een daarna ingetreden bezitsverlies of bezitsstoornis tegen
> derden dezelfde rechtsvorderingen instellen tot terugverkrijging van het
> goed en tot opheffing van de stoornis, die de rechthebbende op het goed
> toekomen. Nochtans moeten deze rechtsvorderingen binnen het jaar na het
> verlies of de stoornis worden ingesteld.
> 2. De vordering wordt afgewezen, indien de verweerder een beter recht dan
> de eiser heeft tot het houden van het goed of de storende handelingen
> krachtens een beter recht heeft verricht, tenzij de verweerder met geweld
> of op heimelijke wijze aan de eiser het bezit heeft ontnomen of diens bezit
> heeft gestoord.

Context: art. 3:314 lid 2 (the owner's claim starts running when a
non-entitled person became possessor, and a later possessor's possession is a
"voortzetting" of that state, so on our reading the completion date does not move when the
good changes hands) and art. 3:306 (twenty years).

## QEX

`theories/Verjaring105.v`. The law is encoded as a consistency condition on a
candidate outcome (who acquires, is the claim granted), because the text
gives no evaluation order:

```coq
Definition lid2_105 c t   := (verlies < voltooiing) && tijdig_ingesteld c && t.
Definition verkrijger_105 c t := if lid2_105 c t then eiser c else verweerder c.
Definition verdict_125 c v := tijdig_ingesteld c
  && (negb (ander_beter_recht c || v =? verweerder c) || geweld_of_heimelijk c).
Definition consistent_huidig c u :=
  verkrijger u = verkrijger_105 c (toegewezen u)
  /\ toegewezen u = verdict_125 c (verkrijger u).
```

Scenario `klok`: Tom has possessed Olga's clock, not in good faith, since
10 May 2006; Olga's claim is completed on 11 May 2026. On 1 March 2026 Tom
loses the clock; Vera finds it and openly keeps it. On 15 September 2026 Tom
sues Vera under 3:125.

* `qex_3_105_lid2_twee_uitkomsten`: both (Tom acquires, claim granted) and
  (Vera acquires, claim dismissed) satisfy 3:105 and 3:125, and they differ.
* `qex_3_105_lid2_precies_twee`: there is no third outcome.
* `huidig_niet_eenduidig`: hence the current text is not a function from
  casus to outcome.

## Green: proposed amendment

Suggested wetswijziging: add a third paragraph to art. 3:105 BW.

> **Art. 3:105 lid 3 (nieuw).** Tegenover een binnen het jaar na het
> bezitsverlies ingestelde rechtsvordering tot terugverkrijging van het bezit
> kan de verweerder zich, ook voor de toepassing van artikel 125 lid 2, niet
> beroepen op een verkrijging krachtens lid 1.

Why this choice: it follows the policy the legislator already chose in
3:103 and 3:105 lid 2 (an involuntary loss that is undone within the year
does not break the earlier possession), and it keeps the 3:125 lid 2 defence
for every *other* better right. The alternative (the finder wins) would make
lid 2's "uit hoofde van een binnen dat jaar ingestelde rechtsvordering"
almost empty for lost goods; it is a policy choice, not a proof result.

`theories/Verjaring105Wijziging.v` (no axioms, no new assumptions):

* `verdict_125_gewijzigd`: the 3:125 verdict with the 3:105 lid 1
  acquisition left out of "beter recht"; `uitkomst_gewijzigd` computes the
  outcome in one pass.
* `gewijzigd_eenduidig`: under the amendment a casus has exactly one lawful
  outcome (`consistent_gewijzigd c u <-> u = uitkomst_gewijzigd c`).
* `gewijzigd_qex_klok`, `gewijzigd_qex_klok_enige`: in the QEX, Tom gets the
  clock back and acquires; that is the only outcome.
* `gewijzigd_kiest_huidige_uitkomst`: on every well-formed casus the amended
  outcome is one the current text already allows (the amendment chooses, it
  never contradicts the current text).
* `gewijzigd_gelijk_bij_eenduidig`: where the current text has one answer,
  the amendment gives that answer.
* `huidig_dubbelzinnig_precies`: the current text is ambiguous exactly when
  the claim is brought in time, the defendant has no better right other than
  3:105, and there was no force or secrecy. So the amendment changes nothing
  outside that case.
* Examples `klok_geweld_*`, `klok_te_laat_*`, `klok_beter_recht_*`: force,
  a late claim, and an independent better right give the same unique answer
  before and after.

What is *not* claimed: that the amended rule is what a Dutch court would do
today, or that 3:105 as a whole is modelled (completion date, stuiting,
3:105 lid 2 recovery outside a lawsuit, and the original owner are not).

## Refactor

No existing statement changed: `sh scripts/statements.sh` on the Green commit
and on the Refactor commit prints all 286 statements identically (checked by
`diff`, no output).

* **`theories/Termijnen.v` (new).** `Datum`, `datum_leb` and
  `binnen_het_jaar` moved verbatim out of `BezitGevolgen.v`, together with
  `datum_ltb` from `Verjaring105.v`. The one-year term "binnen het jaar na
  het bezitsverlies" occurs in 3:103, 3:105 lid 2 and 3:125 lid 1, so the
  prescription slice should not have to import the 3:120–3:125 consequences
  to use it. `BezitGevolgen` re-exports `Termijnen`, so its users are
  unaffected.
* **`scripts/audit.sh`: soundness check.** The audit now fails if a
  `theories/*.v` file is missing from `_CoqProject`; such a file is neither
  built nor audited, so a proof in it would go unchecked. Tested by adding a
  stray file (audit fails) and removing it.
* **`scripts/statements.sh` / `make statements` (new).** Prints the statement
  of every theorem, lemma and example, so future refactors can show by `diff`
  that nothing they prove changed.

## Verification

`make` (clean), `make check-admits` and `make audit` pass: headline 111/111
and all 286/286 theorems, lemmas and examples closed under the global context.

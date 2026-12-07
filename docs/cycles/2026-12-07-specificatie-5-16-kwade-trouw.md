# Cycle 2 (2026-12-07): art. 5:16 lid 2 launders stolen material past art. 3:86

Based on `main` after PRs #1, #2 and #3 were merged (merge commit `d298c25`).
Case chosen by the owner: "the stolen marble".

Statute text, all from the official consolidated XML in `sources/`:
BW Boek 3 (BWBR0005291, 2025-07-01_0), BW Boek 5 (BWBR0005288, 2024-01-01_0),
Auteurswet (BWBR0001886, 2026-01-01_0, added in this cycle). BW Boek 6
(BWBR0005289, 2026-07-16_0) was read for 6:162 and 6:212 but not added.

## Read: the defect in plain language

Boek 3 has a consistent policy on a person who takes a thing that is not
his and knows it:

* a buyer from a non-owner is protected only "te goeder trouw" (3:86 lid 1),
  and even an innocent buyer must return a **stolen** thing for three years
  (3:86 lid 3, except a consumer buying in a shop, or money);
* short prescription needs good faith (3:99); without it, it takes the full
  twenty years of 3:306 before 3:105 helps;
* a possessor in bad faith must hand over the fruits (3:121).

Art. 5:16 lid 2 has no such condition. Whoever forms a new thing "voor
zichzelf" out of someone else's movables becomes its owner, "tenzij de
kosten van de vorming dit wegens hun geringe omvang niet rechtvaardigen".
The original ownership of the material ends. So a thief who carves the
stolen marble into a statue owns the statue at once, and can pass good
title to anyone, **including a buyer who knows the marble was stolen**.

That makes the outcome of 3:86 depend on the thief's labour instead of on
anybody's good faith:

* Bert knowingly buys the stolen raw marble from Cor: not protected
  (3:86 lid 1), Dirk claims it.
* Bert, with the same knowledge, buys the statue Cor carved from it:
  safe, Dirk has nothing to claim.
* An **innocent** private buyer of the raw marble must give it back for
  three years (3:86 lid 3); the **knowing** buyer of the statue never does.

This is a step that gives the wrong answer for a realistic case, measured
against the code's own rules: the good-faith test of 3:86 lid 1 and the
theft protection of 3:86 lid 3 are never reached once the wrongdoer has
done enough work. The wrongdoer can switch them off by his own act.

### Why this is real and not a modelling artefact

The QEX uses the repository's existing `vorming_5_16` (written for PR #3
before this cycle, with no good-faith input because the article has none),
plus a minimal 3:86 with the article's own conditions as inputs. The three
worlds differ in one input only (what the thief did to the marble), and the
buyer's knowledge, price and timing are the same.

### What it is not

* **Not a logical contradiction.** The text gives one answer in every case.
  The defect is that the answer contradicts the good-faith policy the same
  code states in 3:86, 3:99 and 3:121.
* **Not a remedy gap in money.** The victim keeps a claim for damages
  against the thief (6:162) and, against a maker in good faith, a claim
  for unjust enrichment "voor zover dit redelijk is" up to the enrichment
  (6:212). What he loses is the claim **to the thing**: against a thief who
  is insolvent he ranks as an unsecured creditor while the statue goes to
  the thief's creditors or buyers.
* **Probably deliberate.** Secondary sources describe 5:16 lid 2 as tying
  ownership to the formative labour (a short web search found the Sdu
  commentary and an Onderneming en Recht chapter citing Parl. Gesch. Boek 5,
  pp. 109-111). I did not read the parliamentary history itself and did not
  find there, or check, a statement on bad faith. Case law and literature
  were not checked beyond that search. Criminal law (heling, art. 416 Sr)
  was not checked.

## Statute

> **Art. 5:16 lid 2.** Indien iemand voor zichzelf een zaak vormt of doet
> vormen uit of mede uit een of meer hem niet toebehorende roerende zaken,
> wordt hij eigenaar van de nieuwe zaak, tenzij de kosten van de vorming dit
> wegens hun geringe omvang niet rechtvaardigen.

> **Art. 3:86 lid 1.** Ondanks onbevoegdheid van de vervreemder is een
> overdracht overeenkomstig artikel 90, 91 of 93 van een roerende zaak,
> niet-registergoed, of een recht aan toonder of order geldig, indien de
> overdracht anders dan om niet geschiedt en de verkrijger te goeder trouw
> is.
>
> **Lid 3.** Niettemin kan de eigenaar van een roerende zaak, die het bezit
> daarvan door diefstal heeft verloren, deze gedurende drie jaren, te
> rekenen van de dag van de diefstal af, als zijn eigendom opeisen, tenzij:
> a. [aankoop door een consument in een winkel] [...]; of b. het geld dan
> wel toonder- of orderpapier betreft.

Context: 3:99 lid 1 (short prescription "door een bezitter te goeder
trouw"), 3:105 lid 1 ("ook al was zijn bezit niet te goeder trouw", after
the claim has prescribed), 3:121 lid 1 (bad-faith possessor hands over the
fruits), 3:11 (good faith includes "behoorde te kennen"), 5:14 lid 1
(natrekking: no good-faith test either, but it gives the thing to the owner
of the hoofdzaak, not to the actor), 6:212 lid 1 (enrichment "voor zover
dit redelijk is").

## QEX

`theories/Specificatie516.v`. `opeisbaar_huidig c`: can the victim claim
from the buyer the thing the buyer now holds? Persons from
`EigendomVoorbeelden`: Cor steals Dirk's marble (value 500) and sells to
Bert, for a price, within three years, not in a shop, Bert knowing it was
stolen.

* `qex_5_16_witwassen`: raw marble, Dirk can claim it; carved statue, he
  cannot.
* `qex_5_16_arbeid_beslist`: a few scratches (costs slight), Dirk can claim;
  real carving, he cannot.
* `qex_5_16_kwade_koper_beter_af`: an innocent private buyer of the marble
  must give it back; the knowing buyer of the statue need not.
* `huidig_vorming_sluit_3_86_uit` (general): for every well-formed casus
  where the maker formed a new thing with non-slight costs, the victim can
  never claim it, whatever the buyer's faith, the price, the three-year
  term, or the maker's own bad faith.

## The book-scanning angle: explicitly out of scope

The owner's framing: AI companies took authors' works by buying, scanning
and destroying books. I checked whether this case fits the defect above.
It does not, and I found no defect in it that the text supports.

* **5:16 cannot apply to a scan or a model.** Art. 3:2: "Zaken zijn de voor
  menselijke beheersing vatbare stoffelijke objecten." A digital copy or a
  trained model is not a stoffelijk object, so it is not a zaak, and 5:16
  (which speaks of "roerende zaken" and "een nieuwe zaak") does not reach
  it. The storage medium is a zaak, but it is not formed out of the book.
* **Buying and destroying a lawfully bought book is plain ownership.** The
  buyer is owner (3:84); destroying the copy is use of the thing (5:1 lid 2).
  No 5:16 question arises, and the theft rules of 3:86 lid 3 do not apply.
* **The authors' side is copyright, and it is decided separately.**
  Verified in the Auteurswet XML (BWBR0001886, 2026-01-01_0):
  * art. 1: the exclusive right to "openbaar te maken en te verveelvoudigen";
  * art. 13 is not "the reproduction right": it says that verveelvoudiging
    includes translations and adaptations ("bewerking of nabootsing in
    gewijzigden vorm"); art. 14 adds fixing a work on an object;
  * art. 15n: TDM for scientific research by research organisations and
    cultural heritage institutions with lawful access;
  * art. 15o lid 1: a reproduction for TDM is not an infringement "mits
    degene die de tekst- en datamining verricht rechtmatig toegang heeft
    tot het werk en het auteursrecht door de maker of zijn
    rechtverkrijgenden niet uitdrukkelijk op passende wijze is
    voorbehouden, zoals door middel van machinaal leesbare middelen bij een
    online ter beschikking gesteld werk"; lid 2: the copy may be kept "zolang
    dit nodig is voor tekst- en datamining";
  * art. 28 lid 1 is the only bridge to ownership of things: the
    rightholder may claim infringing movables "als zijn eigendom".
* **That the two channels are independent is coherent, not a defect.**
  Copyright is a right in the work, ownership a right in the copy. Whether
  the physical copy survives does not enter 15o, and the text gives one
  answer: it turns on "rechtmatig toegang" and on an express, appropriate
  reservation. Whether a reservation printed in a book is "op passende
  wijze", whether training a model is "tekst- en datamining", and what
  15o lid 2 means for the trained model, are open-textured or EU-law
  questions (the DSM directive behind 15n/15o). I did not check the
  directive, case law or literature, and no amount of Rocq would settle
  them from the Dutch text alone.
* **Where the cases touch.** A scan made from a **stolen** book fails 15o's
  "rechtmatig toegang" (as far as the text goes), while under 5:16 the
  thief who rebinds or otherwise reforms the book could own the new thing.
  That is the same defect as the marble, not a new one, so it is not
  modelled separately.

So no Auteurswet article is modelled in Rocq; the XML is in `sources/` only
so the numbering and quotes above can be checked. Nothing here is a
statement about any real company, product or pending case.

## Green: proposed amendment

Suggested wetswijziging, art. 5:16 lid 2 BW (addition in italics):

> 2. Indien iemand voor zichzelf een zaak vormt of doet vormen uit of mede
> uit een of meer hem niet toebehorende roerende zaken, wordt hij eigenaar
> van de nieuwe zaak, tenzij de kosten van de vorming dit wegens hun geringe
> omvang niet rechtvaardigen *of hij ten tijde van de vorming wist of
> behoorde te weten dat een of meer van die zaken door diefstal uit het
> bezit van de eigenaar zijn geraakt*.

Then lid 1 decides, as it already does for slight costs: the owner of the
material owns the new thing (5:14/5:15 for several owners). Lid 3 ("de
vorige leden") covers the new ground too.

**The policy choice, stated openly.**

* The scope copies 3:86 lid 3 ("door diefstal") and the standard of 3:11
  ("wist of behoorde te weten"). That keeps it narrow: processing goods
  under retention of title, embezzlement, and every maker in good faith,
  including a good-faith maker of stolen material, are unchanged. A wider
  rule (any material taken without consent) is defensible too, but it would
  hit ordinary manufacturing and is a bigger change.
* The victim gets the statue, including the value the thief's work added.
  Whether the thief may claim for that work under 6:212 ("voor zover dit
  redelijk is") is left to that article; it is not modelled.
* The alternative fix, money compensation inside 5:16, would not restore
  the claim to the thing, which is what 3:86 protects.

`theories/Specificatie516Wijziging.v`:

* `vorming_5_16_gewijzigd v kwade_trouw_diefstal`: the amended article;
  `vorming_lid1` when the new input is true.
* `gewijzigd_gelijk_zonder_kwade_trouw` (by construction): without bad
  faith as to theft it is exactly the current `vorming_5_16`, for every
  formation.
* `gewijzigd_arbeid_irrelevant`, `gewijzigd_kwade_trouw_als_geringe_kosten`:
  with bad faith the costs no longer matter, and the answer is what the
  current text gives for slight costs.
* `gewijzigd_gelijk_goede_trouw_vormer`, `gewijzigd_gelijk_zonder_vorming`:
  on the casus, a maker in good faith or no formation gives the current
  answer.
* `gewijzigd_vorming_neutraal`: a maker in bad faith cannot change the
  victim's position by working on the material: the answer is the one 3:86
  gives for the raw material.
* `gewijzigd_kwade_koper_niet_beschermd`: a knowing buyer from a bad-faith
  maker never keeps the thing (3:86 lid 1 is reached again).
* `gewijzigd_qex_witwassen`, `gewijzigd_qex_arbeid`, `gewijzigd_beeld_dirk`:
  in the QEX, Dirk claims the statue as he could the marble, and the statue
  is his.
* Examples `gewijzigd_goede_trouw_vormer_eigenaar`, `gewijzigd_eigen_marmer`,
  `gewijzigd_onschuldige_keten`: good-faith carving, own material and an
  innocent chain are unchanged.

What is *not* claimed: that a court applies 5:16 this way today, or that
the amendment is the only reasonable fix. The model covers one stolen
material and one sale. Mixed materials go through the repository's
existing `vorming_lid1`, which is used here but not separately tested for
theft. 3:86 lid 2, 3:87, 3:90 lid 2 and criminal law are not modelled.

## Refactor

No existing statement changed: `make statements-diff BASE=<Green commit>`
reports every statement of the Green commit unchanged.

* **`theories/Beslis.v` (new).** `eqb_van dec x y` turns a decidable
  equality into a `bool`, with `eqb_van_refl`, `eqb_van_neq` and
  `eqb_van_true`. `persoon_eqb` (`Verjaring105.v`) and `alleen_eigenaar`
  (`Specificatie516.v`) now use it, and the proofs that re-did the same
  `destruct` on `persoon_eq_dec` now cite the lemmas. Other slices keep
  their own `if persoon_eq_dec ...`; changing `RoerendeZaken.is_alleen`
  would mean rewriting existing proofs, so it was left alone.
* **`scripts/statements-diff.sh` / `make statements-diff BASE=<ref>`
  (new).** Automates the refactor check that cycle 1 did by hand: builds
  `<ref>` in a temporary detached worktree, prints its statements with the
  current `statements.sh`, and fails if any of them is changed or missing
  now (new statements are allowed). The worktree is removed afterwards.
  `statements.sh` now prints each type on one line (`Printing Width`), so a
  statement is one record. Tested: weakening `gewijzigd_qex_arbeid` on
  purpose made it fail and name that theorem.
* **`scripts/audit.sh`.** Also fails if a write-up in `docs/cycles/` is not
  linked from `docs/cycles/README.md` (tested: it caught this cycle's
  write-up before the index was updated).

Not refactored, on purpose: `Verjaring105` and `Specificatie516` both
define `Casus`, `mkCasus` and `casus_wf`. Renaming either would change
existing statements, so both keep their names; files that import both get
the later one, and the theorems refer to their own module's definitions.

## Verification

`make` (clean), `make check-admits`, `make audit` (headline 199/199, all
433/433 theorems, lemmas and examples closed under the global context) and
`make statements-diff BASE=<Green commit>` (all 430 statements unchanged,
433 now) pass.

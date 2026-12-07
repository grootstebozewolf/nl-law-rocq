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

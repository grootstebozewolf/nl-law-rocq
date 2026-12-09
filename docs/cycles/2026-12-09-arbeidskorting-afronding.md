# Cycle 4 (2026-12-09): the arbeidskorting maximum is not reached where the next step starts (art. 8.11 lid 2, art. 10.7 lid 2 and lid 8 Wet IB 2001)

Stacked on PR #5 (cycle 3, branch `cycle/2026-12-08-tarief-kolom-iii-daling`),
which is stacked on PR #4 (cycle 2); both were still open and unmerged when
this cycle started, so this PR is stacked too.

Picking rule: known income-tax findings of the repository first. After column
III (cycle 3), the next one is the "arbeidskorting window" that
`Kortingen.v` (`ak_at_11965`) and `Marginal.v` (`step_in_ak_window`) recorded
as a curiosity since slice 1: a 40-cent stretch of income where the net
amount falls. No earlier cycle asked where it comes from, whether it is
systematic, or proposed a fix. That is this cycle.

Statute text: Wet IB 2001 (BWBR0011353), official XML 2026-01-01_1 in
`sources/`; first BWB version of every year 2003-2026 downloaded for the
history and the figures, extracts in
`sources/IB2001_art8.11_10.7_arbeidskorting_2003-2026.txt` (new). Wet LB
1964 (BWBR0002471, 2026-10-08_0, already in `sources/`).

## Read: the defect in plain language

Art. 8.11 lid 2 builds the arbeidskorting from parts. Onderdeel a gives
8,324% of the arbeidsinkomen "met een maximum van € 996". Onderdeel b adds
31,009% of the part above € 11.965. The design is clear from art. 10.7: lid 2
says the percentage of onderdeel a is "het in dat onderdeel genoemde bedrag
[€ 996] [...] te delen door het volgens het vierde lid berekende bedrag"
(which, by lid 4, becomes the threshold of onderdeel b, € 11.965). So a is
meant to hit its maximum exactly where b starts: 996 / 11.965 = **8,32428...%**.

But lid 8 says that percentage is "rekenkundig afgerond op drie decimalen":
8,324%. That is **below** the quotient. 8,324% of € 11.965 is € 995,9666, not
€ 996. The maximum of onderdeel a is first reached at € 11.965,41. For the
first 40 cent of income above € 11.965 both a (8,324%) and b (31,009%) run, so
the arbeidskorting grows by 39,333% of each extra cent, while the levy
(8,10% tax + 27,65% premium volksverzekeringen = 35,75%) grows by less. The
net amount payable **falls** by 0,03583 cent per cent: Esther with an
arbeidsinkomen of € 11.965,20 owes more than Fenna with € 11.965,21 (and
€ 11.965,00 owes 1,43 cent more than € 11.965,40).

The amount is tiny and the window is invisible at whole-euro incomes (at
€ 11.965,00 itself nothing drops). It is nevertheless a step that gives a
wrong answer, produced by the statute's own derivation rule (lid 2 plus lid
8), and it is systematic, not a 2026 slip: with the printed figures of
every year 2014-2026 the maximum of onderdeel a lies below a% x threshold
of onderdeel b in **2017 (window of 251 cent), 2020 (76 cent), 2022 (14
cent), 2025 (38 cent) and 2026 (40 cent)**, i.e. in five of thirteen years: whenever
the rounding of lid 8 happens to go down. In the other years the rounding
went up and the maximum is reached slightly before the threshold, which
causes nothing (a flat stretch). Because Wet LB 1964 art. 22d makes art.
22a follow the figures set under art. 10.7 IB 2001, the wage-tax
arbeidskorting (art. 22a lid 2, same figures, with "bij een tijdvakloon op
jaarbasis") has the same window (reading; not modelled).

Class: **conflicting figures** (the maximum of onderdeel a against the
percentage, rounded, and the threshold of onderdeel b that lid 2 was meant to
reconcile).

## Statute

> **Art. 8.11 lid 2, eerste volzin, Wet IB 2001.** De arbeidskorting
> bedraagt: a. 8,324% van het arbeidsinkomen met een maximum van € 996,
> vermeerderd met: b. 31,009% van het arbeidsinkomen voor zover dat meer
> bedraagt dan € 11.965, waarbij de som van de bedragen berekend op de voet
> van de onderdelen a en b niet meer bedraagt dan € 5.300, alsmede
> vermeerderd met: c. [...]

> **Art. 10.7 lid 2.** Het percentage in artikel 8.11, tweede lid, eerste
> volzin, onderdeel a, wordt berekend door het in dat onderdeel genoemde
> bedrag na toepassing van artikel 10.1 te delen door het volgens het vierde
> lid berekende bedrag.
>
> **Lid 4.** Het in artikel 8.11, tweede lid, eerste volzin, onderdeel b,
> eerstvermelde bedrag wordt gesteld op 43,46% van het twaalfvoud van het in
> artikel 8, eerste lid, onderdeel b, van de Wet minimumloon en
> minimumvakantiebijslag bedoelde bedrag.
>
> **Lid 8.** De volgens het tweede, derde en vijfde lid berekende
> percentages worden rekenkundig afgerond op drie decimalen.

> **Art. 22d Wet LB 1964.** De in de artikelen 22, 22a, 22aa, 22b en 22c
> vermelde bedragen en percentages worden bij het begin van het kalenderjaar
> van rechtswege vervangen door de bedragen en percentages die krachtens de
> artikelen 10.1, 10.6b en 10.7 van de Wet inkomstenbelasting 2001 worden
> vastgesteld ter vervanging van de in de artikelen 8.10, 8.11, 8.16a, 8.17
> en 8.18 van die wet vermelde bedragen en percentages.

## QEX

`theories/ArbeidskortingVenster.v`. `Kortingen.ak` (existing transcription
of art. 8.11 lid 2) and `Combined.net` (existing model person: wages only,
AHK and arbeidskorting) are used unchanged; lid 8 is modelled by
`afgerond_rekenkundig` (nearest integer, half up).

* `ak_a_is_10_7_lid_2_afgerond`: the printed 8,324% **is** the arithmetic
  rounding of 996 / 11.965 (so the figure follows the statute's own rule).
* `ak_a_onder_quotient`: 8,324% x 11.965 < 996, i.e. the rounding went down.
* `ak_a_nog_niet_maximaal_bij_drempel`, `ak_a_maximaal_vanaf_41_cent`: onderdeel a is
  below its maximum for incomes from € 11.965,00 to € 11.965,40 and at its
  maximum from € 11.965,41.
* `qex_fenna_betaalt_minder` / `qex_verschil`: Fenna (€ 11.965,21) owes
  0,03583 cent less than Esther (€ 11.965,20) after both credits.
* `ak_stijgt_sneller_dan_heffing_in_venster`, `net_in_venster`,
  `huidig_net_daling_in_venster`: on the whole gap the credit grows 39,333%
  and the levy 35,75% of the extra income; net at € 11.965,00 + d (1 <= d <=
  40 cent) is net at € 11.965,00 minus 3583 d (scaled units).
* `net_niet_monotoon_in_venster`: the net amount is not monotone there.
* `venster_in_vijf_van_dertien_jaren`: with the printed figures of each year
  2014-2026 (figures: reading; verdict: computed), the gap exists in 2017,
  2020, 2022, 2025, 2026.

Abstractions: only the model person of `Combined.net`. The second sentence
of art. 8.11 lid 2 (floor from the wage-tax arbeidskorting) is not modelled;
whether the final assessment is rounded to whole euros was **not checked**
(it would hide a drop of a cent or two unless it crosses a euro); the
arbeidsinkomen is assumed to carry cents (not checked against the definitions
of the arbeidsinkomen in art. 3.1 and the wage definitions).

## Amending act behind the wording

* **Lid 2 and the rounding** ("wordt rekenkundig afgerond op drie
  decimalen") entered with the original art. 10.7 in the **Wet van 12 december
  2002, Stb. 2002, 615 (Belastingplan 2003 Deel I)**, onderdeel AC, lid 5
  ("Het volgens het tweede lid berekende percentage wordt rekenkundig
  afgerond op drie decimalen"), in force 1 January 2003 per BWB metadata
  (the earliest BWB version of art. 10.7 that was available to fetch is
  2003-01-01_0; earlier versions returned no document).
* **The current form** "De volgens het tweede, derde en vijfde lid berekende
  percentages worden rekenkundig afgerond op drie decimalen" is the **Wet
  van 18 december 2003, Stb. 2003, 526 (Belastingplan 2004)**, onderdeel CC,
  lid 7, in force 1 January 2004 (the lid has been renumbered since: lid 8
  from the 2009 version, and the references changed with the later
  additions; the wording of the sentence is the same).
* **The 2026 figures** 8,324%, € 996, € 11.965 come from the ministerial
  regeling Stcrt. 2025, 40487 (24 December 2025) under art. 10.1 and 10.7,
  which is listed in the BWB metadata of art. 8.11 and 10.7 (version
  2026-01-01), together with Belastingplan 2026, Stb. 2025, 444.

Labels: the gap, its size, the per-year verdicts computed from the printed
figures are **proved in Rocq**. The quotes, the printed per-year figures, the
history of lid 8 and the attribution to Stb. 2002, 615, Stb. 2003, 526 and
Stcrt. 2025, 40487 are **reading**.

## Not checked

Parliamentary history (the explanatory memoranda to Stb. 2002, 615 and
Stb. 2003, 526, and to the arbeidskorting reform of 2014-2019) and case law
were not read. I did not look for a stated reason for "rekenkundig" rather
than rounding up. That the Belastingdienst's published tables use the same
figures was not checked against its 2026 arbeidskorting table.

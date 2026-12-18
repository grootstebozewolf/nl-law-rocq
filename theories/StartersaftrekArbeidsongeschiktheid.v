(** * Cycle 13 (2026-12-18), RED: art. 3.78a lid 1 and lid 4 Wet IB 2001.
      The startersaftrek bij arbeidsongeschiktheid "geldt" with no cap on how
      often it was already applied, while lid 4 states an amount for only
      three cases (0, 1 or 2 prior years in the five preceding calendar years).

    Statute (official consolidated XML in sources/, BWBR0011353 2026-01-01_1,
    same text in 2026-02-21_0; extracts and the amending acts in
    sources/IB2001_art3.78a_startersaftrek_arbeidsongeschiktheid_2007-2026.txt):

      art. 3.78a lid 1, first sentence: "De startersaftrek bij
        arbeidsongeschiktheid geldt voor de ondernemer die in een of meer van
        de vijf voorafgaande kalenderjaren geen ondernemer was, in het
        kalenderjaar recht heeft op een arbeidsongeschiktheidsuitkering als
        bedoeld in het tweede lid, of in het kalenderjaar recht heeft op
        arbeidsondersteuning op grond van de Wet
        arbeidsongeschiktheidsvoorziening jonggehandicapten, niet voldoet aan
        het urencriterium maar wel aan het verlaagde-urencriterium, bedoeld in
        het derde lid, en bij het begin van het kalenderjaar de
        pensioengerechtigde leeftijd, bedoeld in artikel 7a, eerste lid, van
        de Algemene Ouderdomswet, nog niet heeft bereikt."
      Second sentence: not for a 14c Vpb continuer.
      lid 3: the verlaagd-urencriterium is art. 3.6's urencriterium with
        1225 uren replaced by 800 uren.
      lid 4: the deduction "bedraagt" € 12 000 / € 8000 / € 4000, "maar niet
        meer dan hetgeen aan winst is genoten", for 0, 1 or 2 prior years.
        No onderdeel for three or more.
      lid 5: winst is the joint profit as ondernemer from one or more
        enterprises.
      art. 3.74: the ondernemersaftrek is the joint amount of the five
        deductions, onderdeel d the startersaftrek bij arbeidsongeschiktheid.
      art. 3.79a: the MKB-winstvrijstelling is 12,7% of that profit after
        the ondernemersaftrek.

    Contrast, same paragraph, not encoded (the cap this article lacks):
      art. 3.76 lid 3: "en bij hem in die periode niet meer dan tweemaal
        zelfstandigenaftrek is toegepast";
      art. 3.77 lid 2: "en aan hem voor die periode met betrekking tot ten
        hoogste twee kalenderjaren een S&O-verklaring is afgegeven".

    The defect.  Lid 1 does not ask how often "deze aftrek" was applied.
    Lid 4 answers only for zero, one or two prior years.  A disabled starter
    in the fourth year (not an entrepreneur in one year that is still inside
    the five, the deduction applied in the three years since) meets lid 1
    and matches no onderdeel of lid 4.  The amount is none, so the joint
    ondernemersaftrek (art. 3.74) and the MKB-winstvrijstelling, which is a
    percentage of the profit after that joint amount (art. 3.79a), are none
    too.  Present in the inserted text, Stb. 2006, 682; the later acts add
    arbeidsondersteuning, replace 65 with the AOW age, and rename the Wajong
    act.  None adds a fourth amount or a cap in lid 1.

    Abstractions, stated.  Whether the hours count (art. 3.6 lid 2) is an
    input number of hours.  For someone who was not an entrepreneur in one
    or more of the five preceding years, art. 3.6 lid 1 onderdeel b makes
    the "grotendeels" test unnecessary, so the urencriterium is the 1225
    hours and the verlaagd-urencriterium the 800.  The AOW age (art. 7a
    AOW) is a boolean.  Which provision of lid 2, or Wajong
    arbeidsondersteuning, gives the right is one boolean.  How many times
    "deze aftrek is toegepast" in the five preceding years is a count (a
    nat: a number of years is not negative).  The other four parts of the
    ondernemersaftrek are one input amount.  "maar niet meer dan hetgeen
    aan winst is genoten" is the minimum of the statutory amount and the
    winst of lid 5; a loss can make that minimum negative, and art. 3.78a
    does not say "op nihil" (art. 3.76 lid 5 does).  The QEX has a profit
    above every statutory amount, so the cap does not bind.  12,7% is
    127/1000 of the cent amount, truncating; for the QEX profit the
    division is exact.  Not modelled: the set-off against the tax, and
    whether a fourth year is reached in practice. *)

From Stdlib Require Import ZArith PeanoNat Bool Lia.
From NLLaw Require Import Params2026.
Local Open Scope Z_scope.

Record Starter : Type := mkStarter {
  sa_geen_ondernemer : bool;   (* lid 1: not an entrepreneur in one or more of the five preceding years *)
  sa_recht : bool;             (* lid 1: arbeidsongeschiktheidsuitkering (lid 2) or Wajong arbeidsondersteuning *)
  sa_uren : Z;                 (* hours in the calendar year; art. 3.6 lid 2 is folded in *)
  sa_onder_aow : bool;         (* lid 1: under the AOW age at the start of the year *)
  sa_voortzetter_14c : bool;   (* lid 1, second sentence: art. 14c Vpb continuer *)
  sa_toegepast : nat;          (* lid 4: how often this deduction was applied in the five preceding years *)
  sa_winst : Z                 (* lid 5, cents *)
}.

(** Art. 3.6 lid 1 aanhef, and art. 3.78a lid 3 (1225 replaced by 800). *)
Definition sa_uren_1225 (u : Z) : bool := Z.leb 1225 u.
Definition sa_uren_800 (u : Z) : bool := Z.leb 800 u.

(** Art. 3.78a lid 1, first sentence. *)
Definition sa_lid1_volzin (s : Starter) : bool :=
  sa_geen_ondernemer s && sa_recht s &&
  negb (sa_uren_1225 (sa_uren s)) && sa_uren_800 (sa_uren s) &&
  sa_onder_aow s.

(** Art. 3.78a lid 1: the first sentence, and not a 14c continuer. *)
Definition sa_lid1 (s : Starter) : bool :=
  sa_lid1_volzin s && negb (sa_voortzetter_14c s).

(** "maar niet meer dan hetgeen aan winst is genoten". *)
Definition sa_plafond (bedrag winst : Z) : Z := Z.min bedrag winst.

(** Art. 3.78a lid 4.  Onderdelen a, b and c.  Three or more prior years,
    and any other count, match nothing: [None]. *)
Definition sa_bedrag (keer : nat) (winst : Z) : option Z :=
  if Nat.eqb keer 0%nat then Some (sa_plafond (euro 12000) winst)
  else if Nat.eqb keer 1%nat then Some (sa_plafond (euro 8000) winst)
  else if Nat.eqb keer 2%nat then Some (sa_plafond (euro 4000) winst)
  else None.

(** The deduction as lid 1 and lid 4 together.  Where lid 1 holds and lid 4
    has no amount, the result is [None] (no amount at all), not zero. *)
Definition sa_aftrek (s : Starter) : option Z :=
  if sa_lid1 s then sa_bedrag (sa_toegepast s) (sa_winst s) else Some 0.

(** Art. 3.74: the joint amount.  [overig] is onderdelen a, b, c and e.
    A missing startersaftrek makes the joint amount missing. *)
Definition sa_oa (overig : Z) (starters : option Z) : option Z :=
  match starters with Some x => Some (overig + x) | None => None end.

(** Art. 3.79a: 12,7% of the profit after the ondernemersaftrek.
    A missing ondernemersaftrek makes the vrijstelling missing. *)
Definition sa_mkb (winst : Z) (oa : option Z) : option Z :=
  match oa with None => None | Some a => Some (127 * (winst - a) / 1000) end.

(** ** Lid 4 by itself: an amount exactly for 0, 1 and 2 prior years. *)

Theorem sa_lid4_bepaald_tot_twee : forall keer winst,
  (keer <= 2)%nat -> exists n, sa_bedrag keer winst = Some n.
Proof.
  intros keer winst H. destruct keer as [| [| [| k]]].
  - exists (sa_plafond (euro 12000) winst). reflexivity.
  - exists (sa_plafond (euro 8000) winst). reflexivity.
  - exists (sa_plafond (euro 4000) winst). reflexivity.
  - exfalso. lia.
Qed.

Theorem sa_lid4_geen_vanaf_drie : forall keer winst,
  (3 <= keer)%nat -> sa_bedrag keer winst = None.
Proof.
  intros keer winst H. destruct keer as [| [| [| k]]].
  - exfalso. lia.
  - exfalso. lia.
  - exfalso. lia.
  - reflexivity.
Qed.

(** Above every statutory amount the cap does not bind: the three printed
    amounts, € 12 000, € 8000 and € 4000. *)
Theorem sa_lid4_drie : forall winst,
  euro 12000 <= winst ->
  sa_bedrag 0%nat winst = Some (euro 12000) /\
  sa_bedrag 1%nat winst = Some (euro 8000) /\
  sa_bedrag 2%nat winst = Some (euro 4000).
Proof.
  intros winst H.
  assert (H8 : euro 8000 <= winst) by (unfold euro in *; lia).
  assert (H4 : euro 4000 <= winst) by (unfold euro in *; lia).
  unfold sa_bedrag, sa_plafond. simpl. repeat split; f_equal.
  - apply Z.min_l. exact H.
  - apply Z.min_l. exact H8.
  - apply Z.min_l. exact H4.
Qed.

(** The cap does bind: profit € 3.000, no prior year, amount € 3.000. *)
Theorem sa_plafond_voorbeeld : sa_bedrag 0%nat (euro 3000) = Some (euro 3000).
Proof. vm_compute. reflexivity. Qed.

(** ** The QEX.  Sanne, calendar year 2026.  Not an entrepreneur in 2022
    (one of 2021-2025).  The deduction applied in 2023, 2024 and 2025, three
    prior years, each of which lid 4 does price (0, then 1, then 2 prior
    years).  900 hours: the 800, not the 1225.  A WIA benefit (lid 2
    onderdeel a).  Under the AOW age.  Not a 14c continuer.  Profit
    € 20.000. *)
Definition sanne : Starter :=
  mkStarter true true 900 true false 3%nat (euro 20000).

(** The same facts with two prior years: lid 4 onderdeel c, € 4000.
    The gap starts at three, not at two. *)
Definition sanne_twee : Starter :=
  mkStarter true true 900 true false 2%nat (euro 20000).

Theorem sa_qex_lid1 : sa_lid1 sanne = true.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_qex_lid4 : sa_bedrag (sa_toegepast sanne) (sa_winst sanne) = None.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_qex_aftrek : sa_aftrek sanne = None.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_qex_oa : forall overig, sa_oa overig (sa_aftrek sanne) = None.
Proof. intros overig. vm_compute. reflexivity. Qed.

Theorem sa_qex_mkb : forall overig,
  sa_mkb (sa_winst sanne) (sa_oa overig (sa_aftrek sanne)) = None.
Proof. intros overig. vm_compute. reflexivity. Qed.

Theorem sa_grens_twee :
  sa_lid1 sanne_twee = true /\ sa_aftrek sanne_twee = Some (euro 4000).
Proof. vm_compute. split; reflexivity. Qed.

(** ** General.  Every entrepreneur for whom lid 1 holds, with the deduction
    applied in three or more of the five preceding years: lid 4 has no
    amount, the deduction has no amount, and so the ondernemersaftrek and
    the MKB-winstvrijstelling have no amount, whatever the other parts of
    the ondernemersaftrek are. *)
Theorem sa_gap : forall s overig,
  sa_lid1 s = true -> (3 <= sa_toegepast s)%nat ->
  sa_bedrag (sa_toegepast s) (sa_winst s) = None /\
  sa_aftrek s = None /\
  sa_oa overig (sa_aftrek s) = None /\
  sa_mkb (sa_winst s) (sa_oa overig (sa_aftrek s)) = None.
Proof.
  intros s overig H1 H3. unfold sa_aftrek. rewrite H1.
  rewrite (sa_lid4_geen_vanaf_drie (sa_toegepast s) (sa_winst s) H3).
  unfold sa_oa, sa_mkb. repeat split; reflexivity.
Qed.

(** ** The prior-use cap as a parameter.  [sa_cap_geen] is lid 1 as printed
    (no cap).  The amended rule of [StartersaftrekArbeidsongeschiktheidWijziging]
    is the instance that caps at two.  [sa_aftrek] is that instance. *)

Definition sa_cap_geen (_ : nat) : bool := true.

Definition sa_lid1_met (cap : nat -> bool) (s : Starter) : bool :=
  sa_lid1 s && cap (sa_toegepast s).

Definition sa_aftrek_met (cap : nat -> bool) (s : Starter) : option Z :=
  if sa_lid1_met cap s then sa_bedrag (sa_toegepast s) (sa_winst s) else Some 0.

Lemma sa_lid1_met_geen : forall s, sa_lid1_met sa_cap_geen s = sa_lid1 s.
Proof. intros s. unfold sa_lid1_met, sa_cap_geen. apply andb_true_r. Qed.

Lemma sa_aftrek_is_met : forall s, sa_aftrek s = sa_aftrek_met sa_cap_geen s.
Proof.
  intros s. unfold sa_aftrek, sa_aftrek_met. rewrite sa_lid1_met_geen. reflexivity.
Qed.

(** Lid 4 returns an amount exactly for 0, 1 and 2 prior years. *)
Lemma sa_bedrag_some_iff : forall keer winst,
  (exists n, sa_bedrag keer winst = Some n) <-> (keer <= 2)%nat.
Proof.
  intros keer winst. split.
  - intros [n H]. destruct keer as [| [| [| k]]]; try (discriminate H); lia.
  - intros H. apply sa_lid4_bepaald_tot_twee. exact H.
Qed.

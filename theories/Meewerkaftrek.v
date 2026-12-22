(** * Cycle 17 (2026-12-22), RED: art. 3.78 lid 1 and lid 2 Wet IB 2001.
      The meewerkaftrek "geldt" whenever the partner performs unpaid labour
      in the enterprise, while lid 2's table states an amount only from
      525 hours.

    Statute (official consolidated XML in sources/, BWBR0011353 2026-01-01_1,
    same text in 2026-02-21_0; extracts and the original act in
    sources/IB2001_art3.78_meewerkaftrek_2001-2026.txt):

      art. 3.78 lid 1: "De meewerkaftrek geldt voor de ondernemer die aan
        het urencriterium voldoet en van wie de partner zonder enige
        vergoeding arbeid verricht in een onderneming waaruit de
        belastingplichtige als ondernemer winst geniet."
      lid 2: the table.  From 525 and below 875 hours: 1,25% of the winst;
        from 875 and below 1225: 2%; from 1225 and below 1750: 3%;
        from 1750: 4%.  No row for fewer than 525 hours.
      lid 3: winst is the joint profit from enterprises in which the
        partner performs that unpaid labour, minus the three listed items.
      art. 3.6 lid 1: urencriterium, 1225 hours.
      art. 3.74: the ondernemersaftrek is the joint amount of the five
        deductions, onderdeel c the meewerkaftrek.
      art. 3.79a: the MKB-winstvrijstelling is 12,7% of that profit after
        the ondernemersaftrek.

    Contrast, not encoded: art. 3.41 lid 2 opens the KIA table with an
    explicit row "niet meer dan € 2.900: € 0".  Art. 3.78 lid 2 has no
    such row.

    The defect.  Lid 1 does not ask how many hours the partner worked.
    Lid 2 answers only from 525 hours.  An entrepreneur who meets the
    urencriterium, whose partner works 400 unpaid hours, meets lid 1 and
    matches no row of lid 2.  The amount is none, so the joint
    ondernemersaftrek (art. 3.74) and the MKB-winstvrijstelling, which is
    a percentage of the profit after that joint amount (art. 3.79a), are
    none too.  Present in the original text, Stb. 2000, 215, in werking
    2001-01-01.  The WTI records no later version of the article.

    Abstractions, stated.  Whether the entrepreneur's hours count
    (art. 3.6 lid 2) is an input number of hours; the urencriterium is
    taken as 1225 hours (the "grotendeels" test of lid 1 onderdeel a is
    an input folded into that boolean: the QEX meets 1225).  "Partner"
    (art. 1.2) is a boolean.  "Zonder enige vergoeding" is a boolean.
    The hours of the partner are a number.  "Arbeid verricht" is read as
    a positive number of those hours.  The winst of lid 3 is an input
    amount in cents.  A percentage of a negative winst is not rewritten
    to nihil: lid 2 does not say "op nihil".  The QEX has a positive
    winst.  1,25% is 125/10000 of the cent amount, truncating; for the
    amounts used below the division is exact.  12,7% is 127/1000,
    truncating.  The other four parts of the ondernemersaftrek are one
    input amount.  Not modelled: the set-off against the tax, and
    whether 400 unpaid hours occur in practice. *)

From Stdlib Require Import ZArith Bool Lia.
From NLLaw Require Import Params2026.
Local Open Scope Z_scope.

Record Meewerk : Type := mkMeewerk {
  mw_uren : Z;              (* entrepreneur's hours; art. 3.6 lid 2 folded in *)
  mw_partner : bool;        (* lid 1: there is a partner *)
  mw_onbetaald : bool;      (* lid 1: the labour is without any remuneration *)
  mw_partner_uren : Z;      (* lid 2: hours of that unpaid labour *)
  mw_winst : Z              (* lid 3, cents *)
}.

(** Art. 3.6 lid 1 aanhef: 1225 hours. *)
Definition mw_urencriterium (u : Z) : bool := Z.leb 1225 u.

(** "arbeid verricht": a positive number of hours. *)
Definition mw_arbeid (u : Z) : bool := Z.ltb 0 u.

(** Art. 3.78 lid 1.  No test on the partner's hours. *)
Definition mw_lid1 (m : Meewerk) : bool :=
  mw_urencriterium (mw_uren m) && mw_partner m && mw_onbetaald m &&
  mw_arbeid (mw_partner_uren m).

(** Percentage of the winst, truncating toward zero.  [pct] is per 10 000
    (1,25% = 125). *)
Definition mw_pct (pct winst : Z) : Z := pct * winst / 10000.

(** Art. 3.78 lid 2.  Four rows.  Below 525 hours, and any other number
    that matches no row, the table states nothing: [None]. *)
Definition mw_bedrag (uren winst : Z) : option Z :=
  if Z.ltb uren 525 then None
  else if Z.ltb uren 875 then Some (mw_pct 125 winst)
  else if Z.ltb uren 1225 then Some (mw_pct 200 winst)
  else if Z.ltb uren 1750 then Some (mw_pct 300 winst)
  else Some (mw_pct 400 winst).

(** The deduction as lid 1 and lid 2 together.  Where lid 1 holds and lid 2
    has no amount, the result is [None] (no amount at all), not zero. *)
Definition mw_aftrek (m : Meewerk) : option Z :=
  if mw_lid1 m then mw_bedrag (mw_partner_uren m) (mw_winst m) else Some 0.

(** Art. 3.74: the joint amount.  [overig] is onderdelen a, b, d and e.
    A missing meewerkaftrek makes the joint amount missing. *)
Definition mw_oa (overig : Z) (meewerk : option Z) : option Z :=
  match meewerk with Some x => Some (overig + x) | None => None end.

(** Art. 3.79a: 12,7% of the profit after the ondernemersaftrek.
    A missing ondernemersaftrek makes the vrijstelling missing. *)
Definition mw_mkb (winst : Z) (oa : option Z) : option Z :=
  match oa with None => None | Some a => Some (127 * (winst - a) / 1000) end.

(** ** Lid 2 by itself: an amount exactly from 525 hours. *)

Theorem mw_lid2_bepaald_vanaf_525 : forall uren winst,
  525 <= uren -> exists n, mw_bedrag uren winst = Some n.
Proof.
  intros uren winst H. unfold mw_bedrag.
  destruct (Z.ltb uren 525) eqn:E1.
  - apply Z.ltb_lt in E1. lia.
  - destruct (Z.ltb uren 875); [exists (mw_pct 125 winst); reflexivity|].
    destruct (Z.ltb uren 1225); [exists (mw_pct 200 winst); reflexivity|].
    destruct (Z.ltb uren 1750); [exists (mw_pct 300 winst); reflexivity|].
    exists (mw_pct 400 winst). reflexivity.
Qed.

Theorem mw_lid2_geen_onder_525 : forall uren winst,
  uren < 525 -> mw_bedrag uren winst = None.
Proof.
  intros uren winst H. unfold mw_bedrag.
  apply Z.ltb_lt in H. rewrite H. reflexivity.
Qed.

(** The four printed bands, on a winst of € 40.000. *)
Theorem mw_lid2_banden : forall winst,
  winst = euro 40000 ->
  mw_bedrag 525 winst = Some (euro 500) /\
  mw_bedrag 875 winst = Some (euro 800) /\
  mw_bedrag 1225 winst = Some (euro 1200) /\
  mw_bedrag 1750 winst = Some (euro 1600).
Proof.
  intros winst H. subst winst. vm_compute. repeat split; reflexivity.
Qed.

(** ** The QEX.  Noor, calendar year 2026.  Ondernemer, 1300 hours
    (urencriterium).  Partner works 400 hours without any remuneration in
    the enterprise.  Winst of lid 3: € 40.000. *)
Definition noor : Meewerk :=
  mkMeewerk 1300 true true 400 (euro 40000).

(** The same facts with 525 hours: lid 2 first row, 1,25% of € 40.000 =
    € 500.  The gap is below 525, not at 525. *)
Definition noor_525 : Meewerk :=
  mkMeewerk 1300 true true 525 (euro 40000).

Theorem mw_qex_lid1 : mw_lid1 noor = true.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_qex_lid2 : mw_bedrag (mw_partner_uren noor) (mw_winst noor) = None.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_qex_aftrek : mw_aftrek noor = None.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_qex_oa : forall overig, mw_oa overig (mw_aftrek noor) = None.
Proof. intros overig. vm_compute. reflexivity. Qed.

Theorem mw_qex_mkb : forall overig,
  mw_mkb (mw_winst noor) (mw_oa overig (mw_aftrek noor)) = None.
Proof. intros overig. vm_compute. reflexivity. Qed.

Theorem mw_grens_525 :
  mw_lid1 noor_525 = true /\ mw_aftrek noor_525 = Some (euro 500).
Proof. vm_compute. split; reflexivity. Qed.

(** ** General.  Every entrepreneur for whom lid 1 holds, with a positive
    number of partner hours below 525: lid 2 has no amount, the deduction
    has no amount, and so the ondernemersaftrek and the
    MKB-winstvrijstelling have no amount, whatever the other parts of
    the ondernemersaftrek are. *)
Theorem mw_gap : forall m overig,
  mw_lid1 m = true -> 0 < mw_partner_uren m < 525 ->
  mw_bedrag (mw_partner_uren m) (mw_winst m) = None /\
  mw_aftrek m = None /\
  mw_oa overig (mw_aftrek m) = None /\
  mw_mkb (mw_winst m) (mw_oa overig (mw_aftrek m)) = None.
Proof.
  intros m overig H1 [Hpos Hlt]. unfold mw_aftrek. rewrite H1.
  rewrite (mw_lid2_geen_onder_525 (mw_partner_uren m) (mw_winst m) Hlt).
  unfold mw_oa, mw_mkb. repeat split; reflexivity.
Qed.

(** ** The 525-hour test as a parameter of lid 1.  [mw_drempel_geen] is
    lid 1 as printed (no hours test).  The amended rule of
    [MeewerkaftrekWijziging] is the instance that requires 525 hours.
    [mw_aftrek] is that instance. *)

Definition mw_drempel_geen (_ : Z) : bool := true.

Definition mw_lid1_met (drempel : Z -> bool) (m : Meewerk) : bool :=
  mw_lid1 m && drempel (mw_partner_uren m).

Definition mw_aftrek_met (drempel : Z -> bool) (m : Meewerk) : option Z :=
  if mw_lid1_met drempel m then mw_bedrag (mw_partner_uren m) (mw_winst m)
  else Some 0.

Lemma mw_lid1_met_geen : forall m, mw_lid1_met mw_drempel_geen m = mw_lid1 m.
Proof. intros m. unfold mw_lid1_met, mw_drempel_geen. apply andb_true_r. Qed.

Lemma mw_aftrek_is_met : forall m, mw_aftrek m = mw_aftrek_met mw_drempel_geen m.
Proof.
  intros m. unfold mw_aftrek, mw_aftrek_met. rewrite mw_lid1_met_geen. reflexivity.
Qed.

(** Lid 2 returns an amount exactly from 525 hours. *)
Lemma mw_bedrag_some_iff : forall uren winst,
  (exists n, mw_bedrag uren winst = Some n) <-> 525 <= uren.
Proof.
  intros uren winst. split.
  - intros [n H]. destruct (Z_lt_le_dec uren 525) as [Hlt | Hle].
    + rewrite (mw_lid2_geen_onder_525 uren winst Hlt) in H. discriminate H.
    + exact Hle.
  - intros H. apply mw_lid2_bepaald_vanaf_525. exact H.
Qed.

(** * Cycle 17 (2026-12-22), GREEN: art. 3.78 lid 1 Wet IB 2001, the
      meewerkaftrek only where the partner's unpaid labour is at least
      525 hours.

    Proposed rule (suggested wetswijziging in
    docs/cycles/2026-12-22-meewerkaftrek-3-78.md):
      in lid 1, "van wie de partner zonder enige vergoeding arbeid
      verricht" becomes "van wie de partner in het kalenderjaar ten
      minste 525 uren zonder enige vergoeding arbeid verricht".
    Lid 2 is not touched.  "Ten minste 525 uren" is exactly the first
    row of the table.  Where that holds, or where lid 1 already failed,
    the amount is the amount the current text gives.  Where lid 1 holds
    and the partner worked fewer than 525 hours, the current text gives
    no amount and the amended rule gives zero.

    The open-textured inputs stay the fields of [Meewerk].  NOT claimed:
    that practice already refuses the deduction below 525 hours, or how
    the credits are set off against the tax. *)

From Stdlib Require Import ZArith Bool Lia.
From NLLaw Require Import Params2026 Meewerkaftrek.
Local Open Scope Z_scope.

(** At least 525 hours: the first row of lid 2. *)
Definition mw_drempel_525 (u : Z) : bool := Z.leb 525 u.

Lemma mw_drempel_525_le : forall u, mw_drempel_525 u = true <-> 525 <= u.
Proof. intros u. unfold mw_drempel_525. apply Z.leb_le. Qed.

(** Lid 1, amended: the current conditions, and at least 525 hours. *)
Definition mw_lid1_nieuw (m : Meewerk) : bool :=
  mw_lid1 m && mw_drempel_525 (mw_partner_uren m).

(** The deduction under the amended lid 1.  Lid 2 is unchanged.  Where the
    amended lid 1 does not hold, the deduction is zero, a definite amount. *)
Definition mw_aftrek_nieuw (m : Meewerk) : option Z :=
  if mw_lid1_nieuw m then mw_bedrag (mw_partner_uren m) (mw_winst m) else Some 0.

(** ** The QEX is resolved: lid 1 no longer holds, the deduction is € 0,
    and the ondernemersaftrek and the MKB-winstvrijstelling are defined.
    With no other ondernemersaftrek, the MKB-winstvrijstelling on € 40.000
    is 12,7%, € 5.080 (127/1000 of the cent amount; the division is exact). *)

Theorem mw_nieuw_qex_lid1 : mw_lid1_nieuw noor = false.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_nieuw_qex_nul : mw_aftrek_nieuw noor = Some 0.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_nieuw_qex_oa : mw_oa 0 (mw_aftrek_nieuw noor) = Some 0.
Proof. vm_compute. reflexivity. Qed.

Theorem mw_nieuw_qex_mkb :
  mw_mkb (mw_winst noor) (mw_oa 0 (mw_aftrek_nieuw noor)) = Some (euro 5080).
Proof. vm_compute. reflexivity. Qed.

(** ** Totality.  Whenever the amended lid 1 holds, lid 2 has an amount.
    The amended deduction itself always has an amount, and therefore so do
    the ondernemersaftrek and the MKB-winstvrijstelling. *)

Theorem mw_nieuw_lid2_bepaald : forall m,
  mw_lid1_nieuw m = true ->
  exists n, mw_bedrag (mw_partner_uren m) (mw_winst m) = Some n.
Proof.
  intros m H. unfold mw_lid1_nieuw in H.
  apply andb_true_iff in H. destruct H as [_ Hd].
  apply mw_lid2_bepaald_vanaf_525.
  apply (proj1 (mw_drempel_525_le _)). exact Hd.
Qed.

Theorem mw_nieuw_totaal : forall m, exists n, mw_aftrek_nieuw m = Some n.
Proof.
  intros m. unfold mw_aftrek_nieuw.
  destruct (mw_lid1_nieuw m) eqn:H.
  - apply mw_nieuw_lid2_bepaald. exact H.
  - exists 0. reflexivity.
Qed.

Theorem mw_nieuw_oa_totaal : forall m overig,
  exists n, mw_oa overig (mw_aftrek_nieuw m) = Some n.
Proof.
  intros m overig. destruct (mw_nieuw_totaal m) as [a Ha].
  exists (overig + a). unfold mw_oa. rewrite Ha. reflexivity.
Qed.

Theorem mw_nieuw_mkb_totaal : forall m overig,
  exists n, mw_mkb (mw_winst m) (mw_oa overig (mw_aftrek_nieuw m)) = Some n.
Proof.
  intros m overig. destruct (mw_nieuw_oa_totaal m overig) as [a Ha].
  exists (127 * (mw_winst m - a) / 1000). unfold mw_mkb. rewrite Ha. reflexivity.
Qed.

(** ** Agreement.  At least 525 hours, or lid 1 already failing: the
    amended deduction is the current one.  They differ only in the gap. *)

Theorem mw_nieuw_gelijk_vanaf_525 : forall m,
  525 <= mw_partner_uren m -> mw_aftrek_nieuw m = mw_aftrek m.
Proof.
  intros m H. unfold mw_aftrek_nieuw, mw_aftrek, mw_lid1_nieuw.
  rewrite (proj2 (mw_drempel_525_le _) H). rewrite andb_true_r. reflexivity.
Qed.

Theorem mw_nieuw_gelijk_zonder_lid1 : forall m,
  mw_lid1 m = false -> mw_aftrek_nieuw m = mw_aftrek m.
Proof.
  intros m H. unfold mw_aftrek_nieuw, mw_aftrek, mw_lid1_nieuw.
  rewrite H. rewrite andb_false_l. reflexivity.
Qed.

Theorem mw_nieuw_verschil_alleen_gat : forall m,
  mw_aftrek_nieuw m <> mw_aftrek m ->
  mw_lid1 m = true /\ mw_partner_uren m < 525.
Proof.
  intros m H. destruct (mw_lid1 m) eqn:H1.
  - destruct (Z_lt_le_dec (mw_partner_uren m) 525) as [Hlt | Hle].
    + split; [reflexivity | exact Hlt].
    + exfalso. apply H. apply mw_nieuw_gelijk_vanaf_525. exact Hle.
  - exfalso. apply H. apply mw_nieuw_gelijk_zonder_lid1. exact H1.
Qed.

(** The 525-hour boundary stays the first row: € 500 on € 40.000. *)
Theorem mw_nieuw_grens_525 :
  mw_lid1_nieuw noor_525 = true /\ mw_aftrek_nieuw noor_525 = Some (euro 500).
Proof. vm_compute. split; reflexivity. Qed.

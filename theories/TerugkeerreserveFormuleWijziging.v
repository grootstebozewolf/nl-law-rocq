(** * Cycle 28 (2027-01-02), GREEN: proposed art. 3.54a lid 3 Wet IB 2001
      replaces «(100-L/100) deel» by «((100-L)/100) deel».

    Nothing else in art. 3.54a changes: the same continuations form a reserve,
    and lid 2 still takes half of the transfer gain after the reduction. *)

From Stdlib Require Import QArith Qminmax ZArith Lia Lqa.
From NLLaw Require Import TerugkeerreserveFormule.
Local Open Scope Q_scope.

Definition tk_factor_nieuw (L : Q) : Q := (100 - L) / 100.

Definition tk_lid3_nieuw := tk_lid3_met tk_factor_nieuw.
Definition tk_reserve_nieuw := tk_reserve_met tk_factor_nieuw.

Theorem tk_nieuw_qex :
  tk_factor_nieuw tk_L_2027 == 81 / 100 /\
  tk_lid3_nieuw tk_marieke == 81000 /\
  tk_zelfde (tk_reserve_nieuw tk_marieke) (Some 19500).
Proof. vm_compute. repeat split; reflexivity. Qed.

(** The proposal gives the fraction described in Kamerstukken 35 028, nr. 3. *)
Theorem tk_nieuw_is_toelichting : forall g,
  tk_zelfde (tk_reserve_nieuw g) (tk_reserve_toelichting g).
Proof.
  intros g. unfold tk_reserve_nieuw, tk_reserve_toelichting.
  apply tk_reserve_met_zelfde. reflexivity.
Qed.

(** For a rate from 0 to 100, the proposed factor is a fraction from 0 to 1. *)
Theorem tk_nieuw_factor_tussen_0_en_1 : forall L,
  0 <= L -> L <= 100 -> 0 <= tk_factor_nieuw L /\ tk_factor_nieuw L <= 1.
Proof.
  intros L H0 H1. unfold tk_factor_nieuw. rewrite tk_honderdste.
  split.
  - apply Qmult_le_0_compat.
    + unfold Qminus. lra.
    + vm_compute. discriminate.
  - assert (M : (100 - L) * (1 / 100) <= 100 * (1 / 100)).
    { apply Qmult_le_compat_r.
      - unfold Qminus. lra.
      - vm_compute. discriminate. }
    assert (E : 100 * (1 / 100) == 1) by (vm_compute; reflexivity).
    lra.
Qed.

(** For a non-negative profit base and a rate from 0 to 100, the proposed
    reduction lies between zero and that profit base. *)
Theorem tk_nieuw_lid3_grenzen : forall g,
  0 <= tk_L g -> tk_L g <= 100 -> 0 <= tk_grondslag g ->
  0 <= tk_lid3_nieuw g /\ tk_lid3_nieuw g <= tk_grondslag g.
Proof.
  intros g H0 H1 Hg. unfold tk_lid3_nieuw, tk_lid3_met.
  destruct (tk_nieuw_factor_tussen_0_en_1 (tk_L g) H0 H1) as [A B].
  split.
  - apply Qmult_le_0_compat; assumption.
  - rewrite <- (Qmult_1_l (tk_grondslag g)) at 2.
    apply Qmult_le_compat_r; assumption.
Qed.

(** At the corporate tax rate of 20% that applied in 2018, the proposed
    reduction equals the 80% of lid 3 as it read then. *)
Theorem tk_nieuw_bij_20_is_2018 : forall g,
  tk_L g == 20 ->
  tk_zelfde (tk_reserve_nieuw g) (tk_reserve_2018 g).
Proof.
  intros g H. unfold tk_reserve_nieuw, tk_reserve_2018.
  apply tk_reserve_met_zelfde.
  unfold tk_lid3_met, tk_factor_nieuw, tk_factor_2018.
  rewrite H. reflexivity.
Qed.

(** No reserve is formed outside lid 1, under either text. *)
Theorem tk_nieuw_buiten_lid1 : forall g,
  tk_terugkeer g = false ->
  tk_reserve_nieuw g = None /\ tk_reserve g = None.
Proof.
  intros g H.
  assert (B : forall f, tk_reserve_met f g = None).
  { intros f. unfold tk_reserve_met. rewrite H. reflexivity. }
  unfold tk_reserve_nieuw, tk_reserve. split; apply B.
Qed.

(** When no profit remains after lid 3, third sentence, the current and the
    proposed text give the same reduction and the same reserve. *)
Theorem tk_nieuw_behoudt_zonder_grondslag : forall g,
  tk_grondslag g == 0 ->
  tk_lid3_nieuw g == tk_lid3 g /\
  tk_zelfde (tk_reserve_nieuw g) (tk_reserve g).
Proof.
  intros g H. unfold tk_lid3_nieuw, tk_lid3, tk_reserve_nieuw, tk_reserve.
  assert (E : tk_lid3_met tk_factor_nieuw g == tk_lid3_met tk_factor_letterlijk g).
  { rewrite !tk_lid3_met_nul by exact H. reflexivity. }
  split; [exact E | apply tk_reserve_met_zelfde; exact E].
Qed.

(** For a continuation under lid 1, the proposed reserve is higher than the
    literal current reserve by 99/2 times the profit base of lid 3. *)
Theorem tk_nieuw_verschil : forall g,
  (tk_voordeel g - tk_lid3_nieuw g) / 2 -
  (tk_voordeel g - tk_lid3 g) / 2 == 99 * tk_grondslag g / 2.
Proof.
  intros g. unfold tk_lid3_nieuw, tk_lid3, tk_lid3_met.
  change (tk_factor_nieuw (tk_L g)) with (tk_factor_toelichting (tk_L g)).
  transitivity ((tk_factor_letterlijk (tk_L g) - tk_factor_toelichting (tk_L g))
                * tk_grondslag g / 2).
  - field.
  - rewrite tk_factoren_verschil. reflexivity.
Qed.

(** A negative reserve remains possible: Marieke's figures with a transfer
    gain of € 60.000 give a negative reserve of € 10.500. *)
Definition tk_marieke_lager_voordeel : tk_geval :=
  TK_geval true 60000 100000 0 tk_L_2027.

Theorem tk_nieuw_negatieve_reserve :
  tk_zelfde (tk_reserve_nieuw tk_marieke_lager_voordeel) (Some (-10500)) /\ tk_zelfde (tk_reserve tk_marieke_lager_voordeel) (Some (-4960500)).
Proof. vm_compute. split; reflexivity. Qed.

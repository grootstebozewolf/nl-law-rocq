(** * Cycle 20 (2026-12-25), GREEN: proposed art. 3.41 lid 2 Wet IB 2001,
      the last row of the KIA table continues the phase-out formula, floored
      at nihil.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In de tabel in artikel 3.41, tweede lid, van de Wet inkomstenbelasting
      2001 wordt de laatste regel "€ 398.236 – € 0" vervangen door:
      "€ 398.236 – € 20.072 verminderd met 7,56% van het gedeelte van het
      investeringsbedrag dat de € 132.746 te boven gaat, doch niet verder
      dan tot nihil".

    The phase-out row itself is unchanged.  At its end, € 398.236, the
    formula is still € 0,956, so the floor does not bind inside that row.
    Above € 398.236 the last row now gives the same formula, and € 0 once
    the formula would be negative.

    Amounts as in KiaAfbouw.v: investeringsbedrag in cents, result in units
    of 1/10 000 cent. *)

From Stdlib Require Import ZArith Lia Bool.
From NLLaw Require Import InvesteringsaftrekCaribisch KiaAfbouw.

Local Open Scope Z_scope.

Definition kaf_max0 (x : Z) : Z := if x <? 0 then 0 else x.

(** The proposed table of art. 3.41 lid 2 (2026). *)
Definition kaf_nieuw (i : Z) : Z :=
  if i <=? 290000 then 0
  else if i <=? 7168300 then i * 2800
  else if i <=? 13274600 then 2007200 * S_kia
  else kaf_max0 (kaf_formule i).

Lemma kaf_formule_op_grens : kaf_formule 13274600 = 2007200 * S_kia.
Proof. unfold kaf_formule. lia. Qed.

Lemma kaf_formule_daalt : forall i j, i <= j -> kaf_formule j <= kaf_formule i.
Proof. unfold kaf_formule. lia. Qed.

Lemma kaf_max0_monotoon : forall x y, x <= y -> kaf_max0 x <= kaf_max0 y.
Proof.
  intros x y H. unfold kaf_max0.
  destruct (x <? 0) eqn:Ex; destruct (y <? 0) eqn:Ey.
  - lia.
  - apply Z.ltb_lt in Ex. apply Z.ltb_ge in Ey. lia.
  - apply Z.ltb_ge in Ex. apply Z.ltb_lt in Ey. lia.
  - lia.
Qed.

Lemma kaf_max0_pos : forall x, 0 <= x -> kaf_max0 x = x.
Proof. intros x H. unfold kaf_max0. destruct (x <? 0) eqn:E; [apply Z.ltb_lt in E; lia | reflexivity]. Qed.

Lemma kaf_max0_nonneg : forall x, 0 <= kaf_max0 x.
Proof. intros x. unfold kaf_max0. destruct (x <? 0) eqn:E; [apply Z.ltb_lt in E; lia | lia]. Qed.

(** Existing behaviour is kept up to and including € 398.236. *)
Theorem kaf_nieuw_gelijk_tot_grens : forall i, i <= 39823600 -> kaf_nieuw i = kaf_tabel i.
Proof.
  intros i Hi. unfold kaf_nieuw, kaf_tabel.
  destruct (i <=? 290000); [reflexivity|].
  destruct (i <=? 7168300); [reflexivity|].
  destruct (i <=? 13274600); [reflexivity|].
  destruct (i <=? 39823600) eqn:E4.
  - (* inside the phase-out row the formula is at least € 0,956 *)
    assert (Hf : 0 <= kaf_formule i).
    { pose proof (kaf_formule_daalt i 39823600 Hi) as Hd.
      assert (He : kaf_formule 39823600 = 956000) by (unfold kaf_formule, S_kia; lia).
      lia. }
    rewrite (kaf_max0_pos _ Hf). reflexivity.
  - apply Z.leb_gt in E4. lia.
Qed.

(** Above € 398.236 the proposed table is the formula, floored at nihil,
    and it is never below the current € 0. *)
Theorem kaf_nieuw_boven_grens : forall i, 39823600 < i ->
  kaf_nieuw i = kaf_max0 (kaf_formule i) /\ kaf_tabel i <= kaf_nieuw i.
Proof.
  intros i Hi.
  assert (E1 : (i <=? 290000) = false) by (apply Z.leb_gt; lia).
  assert (E2 : (i <=? 7168300) = false) by (apply Z.leb_gt; lia).
  assert (E3 : (i <=? 13274600) = false) by (apply Z.leb_gt; lia).
  assert (E4 : (i <=? 39823600) = false) by (apply Z.leb_gt; lia).
  unfold kaf_nieuw, kaf_tabel. rewrite E1, E2, E3, E4.
  split; [reflexivity | apply kaf_max0_nonneg].
Qed.

(** The proposed table never gives a negative deduction. *)
Theorem kaf_nieuw_niet_negatief : forall i, 0 <= i -> 0 <= kaf_nieuw i.
Proof.
  intros i Hi. unfold kaf_nieuw.
  destruct (i <=? 290000); [lia|].
  destruct (i <=? 7168300); [lia|].
  destruct (i <=? 13274600); [unfold S_kia; lia|].
  apply kaf_max0_nonneg.
Qed.

(** Above € 132.746 the proposed table does not rise when the
    investeringsbedrag rises: the downward jump of the current table is
    gone, and nothing new is introduced. *)
Theorem kaf_nieuw_daalt_na_plateau : forall i j,
  13274600 < i -> i <= j -> kaf_nieuw j <= kaf_nieuw i.
Proof.
  intros i j Hi Hij.
  assert (Ei1 : (i <=? 290000) = false) by (apply Z.leb_gt; lia).
  assert (Ei2 : (i <=? 7168300) = false) by (apply Z.leb_gt; lia).
  assert (Ei3 : (i <=? 13274600) = false) by (apply Z.leb_gt; lia).
  assert (Ej1 : (j <=? 290000) = false) by (apply Z.leb_gt; lia).
  assert (Ej2 : (j <=? 7168300) = false) by (apply Z.leb_gt; lia).
  assert (Ej3 : (j <=? 13274600) = false) by (apply Z.leb_gt; lia).
  unfold kaf_nieuw. rewrite Ei1, Ei2, Ei3, Ej1, Ej2, Ej3.
  apply kaf_max0_monotoon. apply kaf_formule_daalt. exact Hij.
Qed.

(** QEX resolved.  Hanna invests € 398.237: the proposed last row gives
    € 0,8804, not € 0. *)
Theorem kaf_nieuw_qex_hoog : kaf_nieuw kaf_hanna_hoog = 880400.
Proof. vm_compute. reflexivity. Qed.

Theorem kaf_nieuw_qex_laag : kaf_nieuw kaf_hanna_laag = kaf_tabel kaf_hanna_laag.
Proof. vm_compute. reflexivity. Qed.

(** At € 398.237 the proposed deduction is positive, and the one-euro step
    lowers it by € 0,0756, which is 7,56% of € 1, instead of dropping
    it to € 0. *)
Theorem kaf_nieuw_qex_geen_sprong :
  0 < kaf_nieuw kaf_hanna_hoog /\
  kaf_nieuw kaf_hanna_laag - kaf_nieuw kaf_hanna_hoog = 75600.
Proof. vm_compute. split; reflexivity. Qed.

(** In the whole window where the current table gives € 0 while the formula
    is still positive, the proposed table gives that positive formula. *)
Theorem kaf_nieuw_venster : forall i, 39823600 < i -> i <= 39824864 ->
  kaf_nieuw i = kaf_formule i /\ 0 < kaf_nieuw i.
Proof.
  intros i H1 H2.
  destruct (kaf_nieuw_boven_grens i H1) as [Hn _].
  destruct (kaf_venster_nihil_tot_nul i H1 H2) as [_ Hp].
  rewrite Hn, (kaf_max0_pos _ (Z.lt_le_incl _ _ Hp)).
  split; [reflexivity | exact Hp].
Qed.

(** Once the formula is negative, both tables give € 0. *)
Theorem kaf_nieuw_nihil_daarna : forall i, 39824865 <= i ->
  kaf_nieuw i = 0 /\ kaf_tabel i = 0.
Proof.
  intros i Hi.
  destruct (kaf_nieuw_boven_grens i ltac:(lia)) as [Hn _].
  assert (E4 : (i <=? 39823600) = false) by (apply Z.leb_gt; lia).
  assert (E1 : (i <=? 290000) = false) by (apply Z.leb_gt; lia).
  assert (E2 : (i <=? 7168300) = false) by (apply Z.leb_gt; lia).
  assert (E3 : (i <=? 13274600) = false) by (apply Z.leb_gt; lia).
  assert (Hf : kaf_formule i <= kaf_formule 39824865) by (apply kaf_formule_daalt; lia).
  assert (He : kaf_formule 39824865 < 0) by (unfold kaf_formule, S_kia; lia).
  split.
  - rewrite Hn. unfold kaf_max0. destruct (kaf_formule i <? 0) eqn:E; [reflexivity|].
    apply Z.ltb_ge in E. lia.
  - unfold kaf_tabel. rewrite E1, E2, E3, E4. reflexivity.
Qed.

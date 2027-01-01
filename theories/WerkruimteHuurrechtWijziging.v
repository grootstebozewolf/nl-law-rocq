(** * Cycle 27 (2027-01-01), GREEN: proposed art. 3.16 lid 13 excepts a
      separate workspace if the taxpayer meets onderdeel a or onderdeel b
      of lid 1.

    In art. 3.16 lid 13, "het eerste lid, onderdelen a en b" becomes
    "het eerste lid, onderdeel a of onderdeel b".  Whether a workspace is
    separate and where the taxpayer earns the income remain explicit inputs. *)

From Stdlib Require Import List Bool ZArith.
From NLLaw Require Import WerkruimteHuurrecht.
Import ListNotations.
Local Open Scope Z_scope.

Definition hw_nieuw_uitgesloten := hw_lid13_met orb.

Definition hw_nieuw_aftrek (ondernemingshuur : bool) (ps : list hw_post) : Z :=
  hw_aftrek (hw_nieuw_uitgesloten ondernemingshuur) ps.

Definition hw_nieuw_bijtelling (ondernemingshuur : bool) (ps : list hw_post) : bool :=
  hw_bijtelling_met (hw_nieuw_uitgesloten ondernemingshuur) ps.

Theorem hw_nieuw_qex :
  hw_nieuw_aftrek true hw_sanne = 300000 /\
  hw_nieuw_aftrek true hw_tom = 300000 /\
  hw_nieuw_bijtelling true hw_sanne = false /\
  hw_bijtelling true hw_sanne = false.
Proof. repeat split; reflexivity. Qed.

(** If Sanne's only cost were the rent of her workspace, the whole cost would
    be deductible, and the second sentence of art. 3.19 lid 1 would no longer
    switch off the addition for private use. *)
Theorem hw_nieuw_qex_alleen_werkruimte :
  hw_aftrek_lid13 true [HW_post (HW_werkruimte hw_sanne_ruimte) 300000] = 0 /\
  hw_bijtelling true [HW_post (HW_werkruimte hw_sanne_ruimte) 300000] = false /\
  hw_nieuw_aftrek true [HW_post (HW_werkruimte hw_sanne_ruimte) 300000] = 300000 /\
  hw_nieuw_bijtelling true [HW_post (HW_werkruimte hw_sanne_ruimte) 300000] = true.
Proof. repeat split; reflexivity. Qed.

(** For workspace costs within the scope of lid 13, the proposal excludes
    exactly what lid 1 excludes for a private dwelling. *)
Theorem hw_nieuw_werkruimte_als_lid1 : forall w c,
  hw_nieuw_uitgesloten true (HW_post (HW_werkruimte w) c) = hw_lid1_uitgesloten w.
Proof. reflexivity. Qed.

Theorem hw_nieuw_uitzondering_bestaat :
  exists w c, hw_nieuw_uitgesloten true (HW_post (HW_werkruimte w) c) = false.
Proof. exists hw_sanne_ruimte, 300000. reflexivity. Qed.

(** The proposal agrees with the current text on every item whose workspace
    does not meet the conditions of the exception of lid 1. *)
Theorem hw_nieuw_post_behoudt : forall h p,
  (forall w, hw_soort_van p = HW_werkruimte w -> hw_lid1_uitzondering w = false) ->
  hw_nieuw_uitgesloten h p = hw_lid13_uitgesloten h p.
Proof.
  intros h [s c] H. cbn [hw_soort_van] in H.
  unfold hw_nieuw_uitgesloten, hw_lid13_uitgesloten, hw_lid13_met. cbn [hw_soort_van].
  destruct s as [w|]; [|reflexivity].
  rewrite hw_a_en_b_sluiten_elkaar_uit.
  specialize (H w eq_refl). unfold hw_lid1_uitzondering in H.
  rewrite H. destruct (hw_zelfstandig w); reflexivity.
Qed.

Theorem hw_nieuw_behoudt : forall h ps,
  (forall p w, In p ps -> hw_soort_van p = HW_werkruimte w -> hw_lid1_uitzondering w = false) ->
  hw_nieuw_aftrek h ps = hw_aftrek_lid13 h ps /\
  hw_nieuw_bijtelling h ps = hw_bijtelling h ps.
Proof.
  intros h ps H. apply hw_aftrek_bijtelling_gelijk.
  intros p I. apply hw_nieuw_post_behoudt.
  intros w W. exact (H p w I W).
Qed.

(** Costs outside the scope of lid 13 keep their treatment for any list. *)
Theorem hw_nieuw_buiten_bereik : forall ps,
  hw_nieuw_aftrek false ps = hw_aftrek_lid13 false ps /\
  hw_nieuw_bijtelling false ps = hw_bijtelling false ps.
Proof.
  intro ps. apply hw_aftrek_bijtelling_gelijk. reflexivity.
Qed.

(** Other dwelling costs stay excluded, as do costs of a workspace that is
    not a separate part of the dwelling. *)
Theorem hw_nieuw_blijft_uitgesloten : forall w c c',
  hw_nieuw_uitgesloten true (HW_post HW_overig c') = true /\
  (hw_zelfstandig w = false ->
   hw_nieuw_uitgesloten true (HW_post (HW_werkruimte w) c) = true).
Proof.
  intros w c c'. split; [reflexivity|].
  intro H. unfold hw_nieuw_uitgesloten, hw_lid13_met. cbn [hw_soort_van]. rewrite H. reflexivity.
Qed.

(** The proposal never excludes a cost that the literal current text allows. *)
Theorem hw_nieuw_sluit_niet_meer_uit : forall h p,
  hw_lid13_uitgesloten h p = false -> hw_nieuw_uitgesloten h p = false.
Proof.
  intros h [s c] H. unfold hw_nieuw_uitgesloten, hw_lid13_uitgesloten, hw_lid13_met in *.
  cbn [hw_soort_van] in *.
  destruct h; [|reflexivity].
  destruct s as [w|]; [|exact H].
  destruct (hw_zelfstandig w), (hw_lid1_a w), (hw_lid1_b w); try reflexivity; discriminate H.
Qed.

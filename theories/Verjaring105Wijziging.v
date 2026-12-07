(** * Cycle 2026-12-07, GREEN: a proposed amendment that breaks the circle.

    Proposed new art. 3:105 lid 3 (see docs/cycles/):
      "Tegenover een binnen het jaar na het bezitsverlies ingestelde
       rechtsvordering tot terugverkrijging van het bezit kan de verweerder
       zich, ook voor de toepassing van artikel 125 lid 2, niet beroepen op
       een verkrijging krachtens lid 1."

    Effect in the model of [Verjaring105]: in the 3:125 lid 2 test the
    defendant's acquisition under 3:105 lid 1 no longer counts as a better
    right; any other better right still does.  3:105 lid 1 and 2 themselves
    are unchanged.  The verdict then no longer depends on who acquired, so
    the outcome is computed in one pass. *)

From Stdlib Require Import Bool ZArith.
From NLLaw Require Import BezitGevolgen Verjaring105.

Section Wijziging.

Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

(** 3:125 lid 1 and 2 under the proposed 3:105 lid 3. *)
Definition verdict_125_gewijzigd (c : Casus (Persoon := Persoon)) : bool :=
  tijdig_ingesteld c && (negb (ander_beter_recht c) || geweld_of_heimelijk c).

Definition consistent_gewijzigd (c : Casus) (u : Uitkomst) : Prop :=
  verkrijger u = verkrijger_105 c (toegewezen u)
  /\ toegewezen u = verdict_125_gewijzigd c.

Definition uitkomst_gewijzigd (c : Casus) : Uitkomst :=
  mkUitkomst (verkrijger_105 c (verdict_125_gewijzigd c)) (verdict_125_gewijzigd c).

(** The amended rule has exactly one lawful outcome for every casus (also
    outside [casus_wf]): it is a function. *)
Theorem gewijzigd_eenduidig : forall c u,
  consistent_gewijzigd c u <-> u = uitkomst_gewijzigd c.
Proof.
  intros c [v t]; unfold consistent_gewijzigd, uitkomst_gewijzigd; simpl.
  split.
  - intros [Hv Ht]. subst. reflexivity.
  - intros H. injection H as Hv Ht. subst. split; reflexivity.
Qed.

Lemma persoon_eqb_refl : forall x, persoon_eqb persoon_eq_dec x x = true.
Proof. intros x. unfold persoon_eqb. destruct (persoon_eq_dec x x); congruence. Qed.

Lemma persoon_eqb_neq : forall x y, x <> y -> persoon_eqb persoon_eq_dec x y = false.
Proof. intros x y H. unfold persoon_eqb. destruct (persoon_eq_dec x y); congruence. Qed.

(** Conservative: on a well-formed casus the amended outcome is always one of
    the outcomes the current text already allows.  The amendment only
    chooses; it never produces an answer the current text excludes. *)
Theorem gewijzigd_kiest_huidige_uitkomst : forall c,
  casus_wf c -> consistent_huidig persoon_eq_dec c (uitkomst_gewijzigd c).
Proof.
  intros c [Hne Hlt].
  unfold consistent_huidig, uitkomst_gewijzigd, verkrijger_105, verdict_125,
         verdict_125_gewijzigd, lid2_105; simpl.
  rewrite Hlt. split; [reflexivity|].
  destruct (tijdig_ingesteld c), (ander_beter_recht c), (geweld_of_heimelijk c);
    simpl; rewrite ?persoon_eqb_refl, ?(persoon_eqb_neq _ _ Hne); reflexivity.
Qed.

(** Hence where the current text has a single answer, the amended rule gives
    that same answer. *)
Theorem gewijzigd_gelijk_bij_eenduidig : forall c,
  casus_wf c ->
  (forall u1 u2, consistent_huidig persoon_eq_dec c u1 ->
                 consistent_huidig persoon_eq_dec c u2 -> u1 = u2) ->
  forall u, consistent_huidig persoon_eq_dec c u -> u = uitkomst_gewijzigd c.
Proof.
  intros c Hwf Huniek u Hu.
  exact (Huniek u _ Hu (gewijzigd_kiest_huidige_uitkomst c Hwf)).
Qed.

(** Where exactly the current text is ambiguous: a well-formed casus has two
    different lawful outcomes iff the claim was brought in time, the
    defendant has no better right other than 3:105, and there was no force
    or secrecy.  Everywhere else the current text is unambiguous, and by
    [gewijzigd_gelijk_bij_eenduidig] the amendment changes nothing there. *)
Theorem huidig_dubbelzinnig_precies : forall c,
  casus_wf c ->
  ((exists u1 u2, consistent_huidig persoon_eq_dec c u1
                  /\ consistent_huidig persoon_eq_dec c u2 /\ u1 <> u2)
   <-> (tijdig_ingesteld c = true /\ ander_beter_recht c = false
        /\ geweld_of_heimelijk c = false)).
Proof.
  intros c [Hne Hlt]. split.
  - intros [[v1 t1] [[v2 t2] [[Hv1 Ht1] [[Hv2 Ht2] Hdiff]]]]. simpl in *.
    unfold verkrijger_105, lid2_105 in Hv1, Hv2. rewrite Hlt in Hv1, Hv2.
    subst v1 v2. simpl in *.
    assert (Ht : t1 <> t2) by (intros E; subst; apply Hdiff; reflexivity).
    unfold verdict_125 in Ht1, Ht2.
    destruct (tijdig_ingesteld c) eqn:Htij; simpl in *;
      [| destruct t1, t2; congruence].
    destruct t1, t2; try congruence; simpl in *;
      rewrite ?persoon_eqb_refl, ?(persoon_eqb_neq _ _ Hne) in *;
      destruct (ander_beter_recht c), (geweld_of_heimelijk c);
      simpl in *; try congruence; auto.
  - intros [Htij [Hab Hg]].
    exists (mkUitkomst (eiser c) true), (mkUitkomst (verweerder c) false).
    unfold consistent_huidig, verkrijger_105, lid2_105, verdict_125; simpl.
    rewrite Hlt, Htij, Hab, Hg; simpl.
    rewrite persoon_eqb_refl, (persoon_eqb_neq _ _ Hne).
    repeat split; try reflexivity. intros E; injection E; auto.
Qed.

End Wijziging.

(** ** The QEX under the amendment *)

(** The found clock: Tom (the earlier possessor who sued in time) gets the
    clock back and is treated as the possessor on the completion date, so
    he acquires; Vera's claim to 3:105 lid 1 does not defeat his action. *)
Theorem gewijzigd_qex_klok :
  uitkomst_gewijzigd klok = mkUitkomst Tom true.
Proof. reflexivity. Qed.

(** And it is the only lawful outcome under the amendment. *)
Theorem gewijzigd_qex_klok_enige : forall u,
  consistent_gewijzigd klok u -> u = mkUitkomst Tom true.
Proof. intros u H. apply gewijzigd_eenduidig in H. exact H. Qed.

(** Non-defective neighbours of the QEX keep their current answer.
    Vera took the clock by force: unique under the current text, same
    outcome (Tom) under the amendment. *)
Definition klok_geweld : Casus (Persoon := Q) :=
  mkCasus Tom Vera (mkDatum 2026 3 1) (mkDatum 2026 5 11)
          (Some (mkDatum 2026 9 15)) false true.

Example klok_geweld_huidig : forall u,
  consistent_huidig Q_eq_dec klok_geweld u -> u = mkUitkomst Tom true.
Proof. intros [v [|]] [Hv Ht]; simpl in Hv, Ht; subst v; vm_compute in Ht; [reflexivity | discriminate]. Qed.

Example klok_geweld_gewijzigd : uitkomst_gewijzigd klok_geweld = mkUitkomst Tom true.
Proof. reflexivity. Qed.

(** Tom sued too late (2 March 2027): Vera acquires, before and after. *)
Definition klok_te_laat : Casus (Persoon := Q) :=
  mkCasus Tom Vera (mkDatum 2026 3 1) (mkDatum 2026 5 11)
          (Some (mkDatum 2027 3 2)) false false.

Example klok_te_laat_huidig : forall u,
  consistent_huidig Q_eq_dec klok_te_laat u -> u = mkUitkomst Vera false.
Proof. intros [v [|]] [Hv Ht]; simpl in Hv, Ht; subst v; vm_compute in Ht; [discriminate | reflexivity]. Qed.

Example klok_te_laat_gewijzigd : uitkomst_gewijzigd klok_te_laat = mkUitkomst Vera false.
Proof. reflexivity. Qed.

(** Vera is in fact Olga's heir with an independent better right
    ([ander_beter_recht]) and took the clock openly: dismissed, before and
    after the amendment. *)
Definition klok_beter_recht : Casus (Persoon := Q) :=
  mkCasus Tom Vera (mkDatum 2026 3 1) (mkDatum 2026 5 11)
          (Some (mkDatum 2026 9 15)) true false.

Example klok_beter_recht_huidig : forall u,
  consistent_huidig Q_eq_dec klok_beter_recht u -> u = mkUitkomst Vera false.
Proof. intros [v [|]] [Hv Ht]; simpl in Hv, Ht; subst v; vm_compute in Ht; [discriminate | reflexivity]. Qed.

Example klok_beter_recht_gewijzigd :
  uitkomst_gewijzigd klok_beter_recht = mkUitkomst Vera false.
Proof. reflexivity. Qed.

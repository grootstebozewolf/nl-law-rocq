(** * Cycle 24 (2026-12-29), GREEN: proposed art. 6.39a lid 3 Wet IB 2001,
      the partners' maximum is that of art. 6.39 lid 4.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In artikel 6.39a, derde lid, van de Wet inkomstenbelasting 2001
      wordt "artikel 6.39, eerste en tweede lid," vervangen door
      "artikel 6.39, eerste en vierde lid,".

    Art. 6.39 lid 4 is the current partner rule.  The increase amounts,
    the threshold and the evidence rule of art. 6.39 lid 2 are not changed. *)

From Stdlib Require Import QArith Qminmax ZArith Lia Bool.
From NLLaw Require Import CultureleGiftenVerwijzing.
Open Scope Q_scope.

Definition cg_verwijzing_nieuw : cg_lid * cg_lid := (cg_L1, cg_L4).

Definition cg_nieuw (g : cg_geval) : Q :=
  cg_gepaard cg_rol_2026 cg_verwijzing_nieuw g.

Theorem cg_nieuw_verwijst_naar_partnerlid :
  cg_rol_2026 (fst cg_verwijzing_nieuw) = cg_maximum /\
  cg_rol_2026 (snd cg_verwijzing_nieuw) = cg_partnermaximum.
Proof. split; reflexivity. Qed.

(** ** The QEX is resolved. *)
Theorem cg_nieuw_qex_anna_bram : cg_nieuw cg_anna_bram == 6650 # 1.
Proof. vm_compute. reflexivity. Qed.

(** ** In every case the amended rule gives the result of the 2023
       numbering. *)
Theorem cg_nieuw_gelijk_2023 : forall g,
  cg_nieuw g = cg_gepaard cg_rol_2023 cg_verwijzing_huidig g.
Proof. intros [p i1 i2 x]. destruct p; reflexivity. Qed.

(** ** In every case the amended rule agrees with the shared reading of
       the current text. *)
Theorem cg_nieuw_gelijk_gedeeld : forall g,
  cg_nieuw g = cg_huidig_gedeeld g.
Proof. intros [p i1 i2 x]. destruct p; reflexivity. Qed.

(** ** Taxpayers without a partner keep the current result under both
       readings. *)
Theorem cg_nieuw_zonder_partner : forall g,
  cg_partner g = false ->
  cg_nieuw g = cg_huidig_gepaard g /\ cg_nieuw g = cg_huidig_gedeeld g.
Proof. intros [p i1 i2 x] H. simpl in H. subst p. split; reflexivity. Qed.

(** ** If the two current readings agree for a partner case, the amended
       rule gives that same amount. *)
Theorem cg_nieuw_gelijk_als_lezingen_gelijk : forall g,
  cg_huidig_gepaard g == cg_huidig_gedeeld g ->
  cg_nieuw g == cg_huidig_gepaard g.
Proof.
  intros g H. rewrite cg_nieuw_gelijk_gedeeld. symmetry. exact H.
Qed.

(** ** The amended maximum is the 10% maximum increased by the cultural
       gift increase, with or without a partner. *)
Theorem cg_nieuw_maximum : forall g,
  cg_maximum_gepaard cg_rol_2026 cg_verwijzing_nieuw g =
  cg_basismaximum g + cg_verhoging g.
Proof. intros [p i1 i2 x]. destruct p; reflexivity. Qed.

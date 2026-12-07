(** * Eigendom van onroerende zaken: art. 5:21 - 5:24 BW (Boek 5, Titel 3).
    (Art. 5:20, the extent of land ownership, is in [Natrekking.v].)

    Source: BWBR0005288, version 2024-01-01_0 (see [Eigendom.v], sources/).

    Art. 5:21: the owner may use the space above and below the surface
      (lid 1); others may use it so high or so deep that the owner has no
      interest in opposing it (lid 2); not for flying (lid 3).
    Art. 5:22: an erf that is not closed off may be entered by anyone,
      unless the owner may suffer damage or nuisance or has clearly made
      known that it is forbidden without his permission; without prejudice
      to the rules on public roads (not modelled).
    Art. 5:23: an object or animal that came onto another's land other than
      by intent or gross negligence of its owner: the land owner must let
      him search for and remove it (lid 1); the owner of the object pays
      the damage caused, secured by a retention right (lid 2).
    Art. 5:24: "Aan de Staat behoren onroerende zaken die geen andere
      eigenaar hebben."
    All facts ("belang", "schade of hinder", "op duidelijke wijze kenbaar",
    "opzet of grove nalatigheid") are inputs. *)
From Stdlib Require Import Bool ZArith.
From NLLaw Require Import Bezit Eigendom RoerendeZaken.

(** ** Art. 5:21.  [None]: 5:21 does not decide (flying, lid 3). *)
Definition ruimtegebruik_ander_toegestaan_5_21 (vliegen eigenaar_heeft_belang : bool) : option bool :=
  if vliegen then None else Some (negb eigenaar_heeft_belang).

Theorem vliegen_buiten_5_21_lid3 : forall b, ruimtegebruik_ander_toegestaan_5_21 true b = None.
Proof. reflexivity. Qed.

(** ** Art. 5:22.  [None]: the erf is closed off; 5:22 gives no permission
    (and does not by itself forbid). *)
Definition betreden_toegestaan_5_22 (afgesloten schade_of_hinder kenbaar_verboden : bool) : option bool :=
  if afgesloten then None else Some (negb schade_of_hinder && negb kenbaar_verboden).

Theorem betreden_open_erf_5_22 :
  betreden_toegestaan_5_22 false false false = Some true
  /\ betreden_toegestaan_5_22 false false true = Some false
  /\ betreden_toegestaan_5_22 false true false = Some false.
Proof. repeat split. Qed.

(** ** Art. 5:23 *)
Definition moet_opsporing_toestaan_5_23 (op_verzoek opzet_of_grove_nalatigheid : bool) : bool :=
  op_verzoek && negb opzet_of_grove_nalatigheid.

(** Lid 2: retention right for the damage claim, until paid. *)
Definition retentie_5_23_lid2 (schade betaald : Z) : bool := Z.ltb betaald schade.

Theorem opzet_geen_plicht_5_23_lid1 : forall v, moet_opsporing_toestaan_5_23 v true = false.
Proof. intros v. unfold moet_opsporing_toestaan_5_23. rewrite andb_false_r. reflexivity. Qed.

(** ** Art. 5:24 *)
Section Staat.
Context {Persoon Goed : Type}.
Context (roerend : Goed -> bool).
Context (staat : Persoon).

Definition eigendom_5_24 (eig : Goed -> Eigenaarschap Persoon) (g : Goed) : Eigenaarschap Persoon :=
  if roerend g then eig g
  else match eig g with Niemand => Alleen staat | e => e end.

(** No immovable is ownerless. *)
Theorem onroerend_nooit_onbeheerd_5_24 : forall eig g,
  roerend g = false -> eigendom_5_24 eig g <> Niemand.
Proof. intros eig g H. unfold eigendom_5_24. rewrite H. destruct (eig g); discriminate. Qed.

(** An immovable with an owner keeps him; movables are untouched. *)
Theorem andere_eigenaar_5_24 : forall eig g,
  eig g <> Niemand \/ roerend g = true -> eigendom_5_24 eig g = eig g.
Proof.
  intros eig g [H|H]; unfold eigendom_5_24; [destruct (roerend g); [reflexivity|]; destruct (eig g); [contradiction|reflexivity|reflexivity]|rewrite H; reflexivity].
Qed.

(** 5:24 with 5:4: occupying an immovable gives no ownership; it belongs
    to the State, even if the occupier becomes its bezitter. *)
Theorem geen_occupatie_onroerend_5_4_5_24 :
  forall (pdec : forall x y : Persoon, {x = y} + {x <> y})
         (gdec : forall x y : Goed, {x = y} + {x <> y}) soort st p g gt,
  roerend g = false -> eigendom st g = Niemand ->
  eigendom_5_24 (eigendom (inbezitneming_5_4 pdec gdec soort roerend st p g gt)) g = Alleen staat.
Proof.
  intros pdec gdec soort st p g gt Hr Hn.
  rewrite (geen_occupatie_onroerend_5_4 pdec gdec soort roerend st p g gt Hr).
  unfold eigendom_5_24. rewrite Hr, Hn. reflexivity.
Qed.

End Staat.

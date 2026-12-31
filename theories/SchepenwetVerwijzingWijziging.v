(** * Cycle 26 (2026-12-31), GREEN: proposed art. 3.22 lid 4 and art. 3.23
      lid 1 Wet IB 2001 cite art. 1 lid 1 of the Schepenwet.

    The four references point to the lid that now defines "schip".  Whether
    a given object satisfies that definition remains an explicit input.
    The former and the current definition of the Schepenwet are not
    assumed to coincide. *)

From Stdlib Require Import List Bool ZArith.
From NLLaw Require Import SchepenwetVerwijzing.
Local Open Scope Z_scope.

Definition sw_nieuwe_verwijzing := sw_verwijs sw_schepenwet_juli 1.
Definition sw_nieuw_zeescheepvaart := sw_zeescheepvaart_met sw_nieuwe_verwijzing.
Definition sw_nieuw_winst := sw_winst_met sw_nieuwe_verwijzing.

Theorem sw_nieuw_qex :
  sw_nieuw_zeescheepvaart sw_dirk_slepen = Some true /\
  sw_nieuw_zeescheepvaart sw_dirk_heffen = Some true /\
  sw_nieuw_winst sw_dirk_slepen 1000000 200000 = Some 1200000 /\
  sw_nieuw_winst sw_dirk_heffen 1000000 200000 = Some 1200000.
Proof. repeat split; reflexivity. Qed.

(** Every destination and every pair of amounts now gives a result. *)
Theorem sw_nieuw_opgelost : forall b basis andere,
  exists z w,
    sw_nieuw_zeescheepvaart b = Some z /\
    sw_nieuw_winst b basis andere = Some w.
Proof.
  intros b basis andere.
  assert (H : forall o, sw_nieuwe_verwijzing o = Some (sw_huidig_schip o)) by reflexivity.
  unfold sw_nieuw_zeescheepvaart, sw_nieuw_winst, sw_zeescheepvaart_met, sw_winst_met.
  destruct b as [[o|] | o m | q]; cbn [sw_nieuwe_verwijzing sw_verwijs sw_schepenwet_juli sw_zoek Nat.eqb].
  - destruct (sw_huidig_schip o); eauto 10.
  - eauto 10.
  - destruct m; destruct (sw_huidig_schip o); eauto 10.
  - eauto 10.
Qed.

Theorem sw_nieuw_definitie : forall o,
  sw_nieuwe_verwijzing o =
  Some (negb (sw_luchtvaartuig o) && sw_gebouwd_om_te_drijven o && sw_drijft_of_dreef o).
Proof. reflexivity. Qed.

(** An aircraft is not a ship under the current definition. *)
Theorem sw_nieuw_luchtvaartuig : forall o,
  sw_luchtvaartuig o = true ->
  sw_nieuw_zeescheepvaart (SW_slepen o false) = Some false /\
  sw_nieuw_zeescheepvaart (SW_heffen (SW_hef_voorwerp o)) = Some false.
Proof.
  intros o H. unfold sw_nieuw_zeescheepvaart, sw_zeescheepvaart_met,
    sw_nieuwe_verwijzing, sw_verwijs, sw_schepenwet_juli, sw_zoek.
  cbn [Nat.eqb]. unfold sw_huidig_schip. rewrite H. split; reflexivity.
Qed.

(** Wherever the current literal text already decides, the proposal agrees. *)
Theorem sw_nieuw_behoudt_huidig : forall b basis andere,
  (forall z, sw_zeescheepvaart b = Some z -> sw_nieuw_zeescheepvaart b = Some z) /\
  (forall w, sw_winst b basis andere = Some w -> sw_nieuw_winst b basis andere = Some w).
Proof.
  intros b basis andere.
  assert (C : forall o, sw_huidige_verwijzing o = None) by reflexivity.
  unfold sw_zeescheepvaart, sw_winst, sw_nieuw_zeescheepvaart, sw_nieuw_winst,
    sw_zeescheepvaart_met, sw_winst_met.
  destruct b as [[o|] | o m | q]; cbn iota beta.
  - rewrite C. split; intros ? E; discriminate E.
  - split; intros ? E; exact E.
  - rewrite C. destruct m; split; intros ? E; first [exact E | discriminate E].
  - split; intros ? E; exact E.
Qed.

(** For an object on which the former and the current definition agree,
    the proposal gives the result that the former text gave. *)
Theorem sw_nieuw_als_juni : forall b basis andere,
  (match b with
   | SW_heffen (SW_hef_voorwerp o) => sw_oud_schip o = sw_huidig_schip o
   | SW_slepen o _ => sw_oud_schip o = sw_huidig_schip o
   | _ => True
   end) ->
  sw_nieuw_zeescheepvaart b = sw_zeescheepvaart_met sw_juni_verwijzing b /\
  sw_nieuw_winst b basis andere = sw_winst_met sw_juni_verwijzing b basis andere.
Proof.
  intros b basis andere H.
  unfold sw_nieuw_zeescheepvaart, sw_nieuw_winst, sw_zeescheepvaart_met, sw_winst_met.
  destruct b as [[o|] | o m | q]; try (split; reflexivity);
    change (sw_nieuwe_verwijzing o) with (Some (sw_huidig_schip o));
    change (sw_juni_verwijzing o) with (Some (sw_oud_schip o));
    rewrite H; split; reflexivity.
Qed.

(** The two definitions differ for some objects: a self-propelled ship that
    is not being towed across the sea was not among the objects expressly
    named by the former lid 2, and is a ship under lid 1. *)
Definition sw_zelfvarend_schip : sw_object :=
  {| sw_luchtvaartuig := false;
     sw_gebouwd_om_te_drijven := true;
     sw_drijft_of_dreef := true;
     sw_vroegere_soort := true;
     sw_over_zee_gesleept := false |}.

Theorem sw_definities_verschillen :
  sw_oud_schip sw_zelfvarend_schip = false /\
  sw_huidig_schip sw_zelfvarend_schip = true.
Proof. split; reflexivity. Qed.

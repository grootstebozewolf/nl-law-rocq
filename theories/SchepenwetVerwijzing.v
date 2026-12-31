(** * Cycle 26 (2026-12-31), RED: art. 3.22 lid 4 and art. 3.23 lid 1 Wet IB
      2001 cite art. 1 lid 2 of the Schepenwet, which no longer exists.

    Statute (official consolidated XML, sources/BWBR0011353_2026-02-21_0.xml;
    history in sources/IB2001_art3.22_3.23_schepenwet_2000-2026.txt):

      art. 3.22 lid 4 onderdeel a onder 5°:
        "het verrichten van takel- en hefwerkzaamheden op zee aan schepen als
         bedoeld in artikel 1, tweede lid, van de Schepenwet of aan
         installaties ten behoeve van de exploratie of exploitatie van
         natuurlijke rijkdommen op zee;"
      art. 3.22 lid 4 onderdeel b onder 2°:
        "het verrichten van sleep- en hulpwerkzaamheden op zee aan schepen als
         bedoeld in artikel 1, tweede lid, van de Schepenwet, niet zijnde ..."

    The same reference occurs in art. 3.23 lid 1, fourth sentence, onder 4°
    and 6°.  Since 1 July 2026 (Stb. 2026, 39), art. 1 of the Schepenwet has
    only a first lid.

    [None] means that the cited lid does not exist, so the written reference
    yields no answer.  This is the literal reading; it does not model a court
    that would substitute the definition now found in lid 1.  Factual and
    open-textured notions are explicit boolean inputs.  The former lid 2 is
    encoded only for the objects it expressly names ("wordt onder "schip"
    begrepen").  Other conditions of the tonnage regime are outside the
    model. *)

From Stdlib Require Import List Bool ZArith.
Import ListNotations.
Local Open Scope Z_scope.

Record sw_object := SW_object {
  sw_luchtvaartuig : bool;
  sw_gebouwd_om_te_drijven : bool;
  sw_drijft_of_dreef : bool;
  (** A vaartuig, sleepschip, dok or similar floating object. *)
  sw_vroegere_soort : bool;
  (** Towed across the sea to its destination. *)
  sw_over_zee_gesleept : bool
}.

Definition sw_definitie := sw_object -> bool.

(** Former art. 1 lid 2 Schepenwet, until 30 June 2026. *)
Definition sw_oud_schip (o : sw_object) : bool :=
  sw_vroegere_soort o && sw_over_zee_gesleept o.

(** Art. 1 lid 1 Schepenwet, definition of "schip", from 1 July 2026. *)
Definition sw_huidig_schip (o : sw_object) : bool :=
  negb (sw_luchtvaartuig o) && sw_gebouwd_om_te_drijven o && sw_drijft_of_dreef o.

Definition sw_artikel := list (nat * sw_definitie).

Fixpoint sw_zoek (a : sw_artikel) (lid : nat) : option sw_definitie :=
  match a with
  | [] => None
  | (n, d) :: rest => if Nat.eqb n lid then Some d else sw_zoek rest lid
  end.

(** Only the leden that define "schip" are listed.  Former lid 1 and lid 3
    defined other terms. *)
Definition sw_schepenwet_juni : sw_artikel :=
  [(2%nat, sw_oud_schip)].
Definition sw_schepenwet_juli : sw_artikel :=
  [(1%nat, sw_huidig_schip)].

Definition sw_verwijs (a : sw_artikel) (lid : nat) (o : sw_object) : option bool :=
  match sw_zoek a lid with
  | Some d => Some (d o)
  | None => None
  end.

Inductive sw_hefdoel :=
| SW_hef_voorwerp (o : sw_object)
| SW_hef_installatie.  (** Installation for exploration or exploitation of natural resources at sea. *)

(** Destination of the exploited ship, under art. 3.22 lid 4 and art. 3.23
    lid 1 fourth sentence. *)
Inductive sw_bestemming :=
| SW_heffen (x : sw_hefdoel)
| SW_slepen (o : sw_object) (voornamelijk_meren : bool)
(** Other destinations of art. 3.22 lid 4; the boolean says whether the
    destination qualifies as sea shipping. *)
| SW_anders (kwalificeert : bool).

(** The object whose classification both articles take from the Schepenwet. *)
Definition sw_genoemd_voorwerp (b : sw_bestemming) : option sw_object :=
  match b with
  | SW_heffen (SW_hef_voorwerp o) | SW_slepen o _ => Some o
  | SW_heffen SW_hef_installatie | SW_anders _ => None
  end.

(** Art. 3.22 lid 4, with the meaning of the reference to ships left open. *)
Definition sw_zeescheepvaart_met (r : sw_object -> option bool) (b : sw_bestemming) : option bool :=
  match b with
  | SW_heffen (SW_hef_voorwerp o) => r o
  | SW_heffen SW_hef_installatie => Some true
  | SW_slepen o voornamelijk_meren =>
      if voornamelijk_meren then Some false else r o
  | SW_anders q => Some q
  end.

(** Art. 3.23 lid 1 fourth sentence, onder 4° and 6°: add the profit from
    other activities to the tonnage profit.  For other destinations the
    tonnage profit [basis] already includes any addition under the other
    numbers, which do not depend on this reference.  The exclusion for
    mooring ships in art. 3.22 lid 4 onderdeel b onder 2° is not repeated in
    art. 3.23 lid 1. *)
Definition sw_winst_met (r : sw_object -> option bool) (b : sw_bestemming)
    (basis andere : Z) : option Z :=
  let voeg (x : option bool) :=
    match x with
    | Some true => Some (basis + andere)%Z
    | Some false => Some basis
    | None => None
    end in
  match b with
  | SW_heffen (SW_hef_voorwerp o) => voeg (r o)
  | SW_heffen SW_hef_installatie => Some (basis + andere)%Z
  | SW_slepen o _ => voeg (r o)
  | SW_anders _ => Some basis
  end.

(** Both articles depend on the reference only through the object named. *)
Lemma sw_met_gelijk : forall r1 r2 b basis andere,
  (match sw_genoemd_voorwerp b with
   | Some o => r1 o = r2 o
   | None => True
   end) ->
  sw_zeescheepvaart_met r1 b = sw_zeescheepvaart_met r2 b /\
  sw_winst_met r1 b basis andere = sw_winst_met r2 b basis andere.
Proof.
  intros r1 r2 b basis andere H.
  destruct b as [[o|] | o [|] | q]; try (split; reflexivity);
    cbn [sw_genoemd_voorwerp] in H;
    unfold sw_zeescheepvaart_met, sw_winst_met;
    rewrite H; split; reflexivity.
Qed.

(** A reference that yields an answer for every object yields answers in both articles. *)
Lemma sw_met_opgelost : forall (d : sw_definitie) r b basis andere,
  (forall o, r o = Some (d o)) ->
  exists z w,
    sw_zeescheepvaart_met r b = Some z /\
    sw_winst_met r b basis andere = Some w.
Proof.
  intros d r b basis andere H.
  destruct (sw_met_gelijk r (fun o => Some (d o)) b basis andere) as [E1 E2].
  - destruct (sw_genoemd_voorwerp b); [apply H | exact I].
  - rewrite E1, E2.
    destruct b as [[o|] | o [|] | q];
      cbn [sw_zeescheepvaart_met sw_winst_met];
      try (destruct (d o)); eexists _, _; split; reflexivity.
Qed.

Definition sw_huidige_verwijzing := sw_verwijs sw_schepenwet_juli 2.
Definition sw_juni_verwijzing := sw_verwijs sw_schepenwet_juni 2.

Definition sw_zeescheepvaart := sw_zeescheepvaart_met sw_huidige_verwijzing.
Definition sw_winst := sw_winst_met sw_huidige_verwijzing.

(** QEX.  Dirk's tugboat tows a floating dock across the North Sea from
    Rotterdam to Bergen in August 2026.  The dock is not an aircraft, was
    built to float and floats.  The tugboat does not mainly moor seagoing
    ships.  A single scenario for each of the two kinds of work. *)
Definition sw_drijvend_dok : sw_object :=
  {| sw_luchtvaartuig := false;
     sw_gebouwd_om_te_drijven := true;
     sw_drijft_of_dreef := true;
     sw_vroegere_soort := true;
     sw_over_zee_gesleept := true |}.

Definition sw_dirk_slepen : sw_bestemming := SW_slepen sw_drijvend_dok false.
Definition sw_dirk_heffen : sw_bestemming := SW_heffen (SW_hef_voorwerp sw_drijvend_dok).

Theorem sw_qex_juni_opgelost :
  sw_zeescheepvaart_met sw_juni_verwijzing sw_dirk_slepen = Some true /\
  sw_zeescheepvaart_met sw_juni_verwijzing sw_dirk_heffen = Some true /\
  sw_winst_met sw_juni_verwijzing sw_dirk_slepen 1000000 200000 = Some 1200000 /\
  sw_winst_met sw_juni_verwijzing sw_dirk_heffen 1000000 200000 = Some 1200000.
Proof. repeat split; reflexivity. Qed.

Theorem sw_qex_juli_onopgelost :
  sw_zoek sw_schepenwet_juli 2 = None /\
  sw_zeescheepvaart sw_dirk_slepen = None /\
  sw_zeescheepvaart sw_dirk_heffen = None /\
  sw_winst sw_dirk_slepen 1000000 200000 = None /\
  sw_winst sw_dirk_heffen 1000000 200000 = None.
Proof. repeat split; reflexivity. Qed.

(** Under the literal current text the reference is unresolved for every object. *)
Theorem sw_huidig_altijd_onopgelost : forall o,
  sw_zeescheepvaart (SW_slepen o false) = None /\
  sw_zeescheepvaart (SW_heffen (SW_hef_voorwerp o)) = None /\
  forall basis andere,
    sw_winst (SW_slepen o false) basis andere = None /\
    sw_winst (SW_heffen (SW_hef_voorwerp o)) basis andere = None.
Proof. intro o. repeat split; intro; reflexivity. Qed.

(** Lifting work on an installation, and a tugboat that mainly moors
    seagoing ships, are still decided by the current text of art. 3.22. *)
Theorem sw_qex_contrast :
  sw_zeescheepvaart (SW_heffen SW_hef_installatie) = Some true /\
  sw_zeescheepvaart (SW_slepen sw_drijvend_dok true) = Some false.
Proof. split; reflexivity. Qed.

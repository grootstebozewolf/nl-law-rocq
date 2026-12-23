(** * Cycle 18 (2026-12-23), GREEN: proposed art. 3.76 lid 4 Wet IB 2001.

    Proposed wording (lid 4): "het bedrag van de zelfstandigenaftrek volgens
    het tweede en derde lid" becomes "het in het tweede lid vermelde bedrag,
    vermeerderd met de verhoging, bedoeld in het derde lid".

    Lid 4 then halves the amount printed in lid 2 (not the amount lid 2
    assigns, which exists only below the AOW age) plus the lid 3 verhoging
    where that applies.  Lid 2, 3 and 5 are unchanged; lid 5's
    "In afwijking in zoverre van het tweede en vierde lid" still points at
    the two amount rules. *)

From Stdlib Require Import ZArith Bool Lia.
From NLLaw Require Import Params2026 ZelfstandigenaftrekAow.
Local Open Scope Z_scope.

(** "het in het tweede lid vermelde bedrag, vermeerderd met de verhoging,
    bedoeld in het derde lid": no condition of lid 2 is carried along. *)
Definition zsa_lid4_nieuw (z : Zelfst) : Z := zsa_bedrag2 + zsa_lid3 z.

Definition zsa_aftrek_nieuw (z : Zelfst) : option Z :=
  zsa_aftrek_met (fun z => Some (zsa_lid4_nieuw z)) z.

(** The QEX is resolved: Gerrit € 600, the AOW-age starter € 1.661,50. *)
Theorem zsa_nieuw_qex :
  zsa_aftrek_nieuw gerrit = Some (euro 600) /\
  zsa_aftrek_nieuw gerrit_starter = Some 166150.
Proof. vm_compute. split; reflexivity. Qed.

(** Total: every entrepreneur gets an amount. *)
Theorem zsa_nieuw_totaal : forall z, exists n, zsa_aftrek_nieuw z = Some n.
Proof.
  intros z. unfold zsa_aftrek_nieuw, zsa_aftrek_met, zsa_lid2.
  destruct (negb (zsa_urencrit z)); [eexists; reflexivity|].
  destruct (zsa_aow z); eexists; reflexivity.
Qed.

(** Unchanged below the AOW age (lid 2 and lid 3 as before). *)
Theorem zsa_nieuw_gelijk_onder_aow : forall z,
  zsa_aow z = false -> zsa_aftrek_nieuw z = zsa_aftrek z.
Proof.
  intros z Ha. unfold zsa_aftrek_nieuw, zsa_aftrek, zsa_aftrek_met.
  rewrite Ha. reflexivity.
Qed.

(** Unchanged without the urencriterium (lid 1: no deduction, 0). *)
Theorem zsa_nieuw_gelijk_zonder_urencrit : forall z,
  zsa_urencrit z = false -> zsa_aftrek_nieuw z = zsa_aftrek z.
Proof.
  intros z Hu. unfold zsa_aftrek_nieuw, zsa_aftrek, zsa_aftrek_met.
  rewrite Hu. reflexivity.
Qed.

(** The amended text gives, everywhere, what the wide reading of the
    current text gives: it writes that reading into the statute. *)
Theorem zsa_nieuw_gelijk_ruim : forall z, zsa_aftrek_nieuw z = zsa_aftrek_ruim z.
Proof. intros z. reflexivity. Qed.

(** At AOW age: exactly half the lid 2 amount plus verhoging, then lid 5. *)
Theorem zsa_nieuw_aow : forall z,
  zsa_urencrit z = true -> zsa_aow z = true ->
  zsa_aftrek_nieuw z = Some (zsa_lid5 z ((zsa_bedrag2 + zsa_lid3 z) / 2)).
Proof.
  intros z Hu Ha. unfold zsa_aftrek_nieuw, zsa_aftrek_met, zsa_lid4_nieuw.
  rewrite Hu, Ha. reflexivity.
Qed.

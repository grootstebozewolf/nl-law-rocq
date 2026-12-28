(** * Cycle 23 (2026-12-28), GREEN: proposed art. 7.8 lid 6 Wet IB 2001,
      the leftover words of the old delegation lapse.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In artikel 7.8, zesde lid, van de Wet inkomstenbelasting 2001
      vervalt " aan de inhoud en de vormgeving van de inkomensverklaring".

    The last sentence then ends at "is voldaan.", which is the sentence
    written in the replacement text of Stb. 2025, 431 art. I onderdeel N.

    The amendment deletes only those leftover words.  The first sentence
    of lid 6, the request rule, and the power to allow other proof of the
    conditions are unchanged. *)

From Stdlib Require Import String Bool.
From NLLaw Require Import InkomensverklaringRestant.
Open Scope string_scope.

(** Last sentence after the proposed amendment, without the final period. *)
Definition ikv_zin_nieuw : string := ikv_zin_opdracht.

Theorem ikv_nieuw_zin_is_opdracht :
  ikv_zin_nieuw = ikv_zin_opdracht.
Proof. reflexivity. Qed.

Theorem ikv_nieuw_zin_zonder_restant :
  ikv_zin_nieuw <> ikv_zin_consolidatie.
Proof. discriminate. Qed.

(** Under the amended sentence the leftover words are absent, so the
    reading that attached them has nothing to attach.  The amended rule
    is the reading that ignores the leftover words. *)
(** Proposed lid 6: the leftover words are gone, so the alternative
    route is the route of the sentence written by the amending act. *)
Definition ikv_nieuw (g : ikv_geval) : bool := ikv_met true g.

(** ** The QEX is resolved: Lena qualifies. *)

Theorem ikv_nieuw_qex_lena :
  ikv_nieuw ikv_lena = true.
Proof. reflexivity. Qed.

(** ** Existing behaviour on the reading that ignores the leftover words. *)

Theorem ikv_nieuw_gelijk_negeer : forall g,
  ikv_nieuw g = ikv_negeer_restant g.
Proof. intros g. reflexivity. Qed.

(** Where the alternative route is not reached, the amended rule agrees
    with the attaching reading as well: the first sentence, the absence
    of a request, and a provided statement are unchanged. *)
Theorem ikv_nieuw_gelijk_hecht_buiten_alternatieve_route :
  forall eisen g,
    ikv_basis g <> None ->
    ikv_nieuw g = ikv_hecht_restant eisen g.
Proof.
  intros eisen g H.
  unfold ikv_nieuw, ikv_hecht_restant, ikv_met.
  destruct (ikv_basis g) as [b|].
  - reflexivity.
  - exfalso. apply H. reflexivity.
Qed.

(** If the residence or income condition fails, nobody qualifies. *)
Theorem ikv_nieuw_zonder_voorwaarden : forall g,
  ikv_inwoner_en_belast g && ikv_inkomen_voorwaarde g = false ->
  ikv_nieuw g = false.
Proof.
  intros g H. unfold ikv_nieuw, ikv_met, ikv_basis.
  rewrite H. reflexivity.
Qed.

(** If the inspector does not request the statement, the statement is
    not required. *)
Theorem ikv_nieuw_zonder_verzoek : forall g,
  ikv_inwoner_en_belast g = true ->
  ikv_inkomen_voorwaarde g = true ->
  ikv_inspecteur_verzoekt g = false ->
  ikv_nieuw g = true.
Proof.
  intros g H1 H2 H3. unfold ikv_nieuw, ikv_met, ikv_basis.
  rewrite H1, H2, H3. reflexivity.
Qed.

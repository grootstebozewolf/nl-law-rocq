(** * Cycle 23 (2026-12-28), RED: art. 7.8 lid 6 Wet IB 2001, the last
      sentence ends with words that the amending instruction left behind.

    Art. 7.8 lid 6 defines the kwalificerende buitenlandse belastingplichtige.
    Since 1 January 2026 its last sentence reads (consolidation 2026-02-21_0):

      "De inspecteur kan die belastingplichtige na dat verzoek alsnog de
      mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan
      de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b,
      is voldaan aan de inhoud en de vormgeving van de inkomensverklaring."

    The sentence the amending act wrote ends at "is voldaan".  The words
    "aan de inhoud en de vormgeving van de inkomensverklaring" are the
    object of the old second sentence, "Bij algemene maatregel van bestuur
    kunnen eisen worden gesteld aan de inhoud en de vormgeving van de
    inkomensverklaring ...".  Stb. 2025, 431 art. I onderdeel N replaced
    only "verstrekt. Bij algemene maatregel van bestuur kunnen eisen worden
    gesteld " and deleted only the clause about the verklaring achterwege
    blijven.  The object between those two strings was neither replaced nor
    deleted, and it stayed.

    QEX: Lena lives in Belgium and is taxed there as a resident.  Her income
    meets onderdeel a.  The inspector asks for an inkomensverklaring.  The
    Belgian tax authority does not sign it.  Lena offers other documents
    that make the income condition plausible, and the inspector is willing
    to let her do so.

    Two readings of the printed last sentence:
    * ignore the leftover words: the inspector may allow other proof of the
      conditions, and Lena can be a kwalificerende buitenlandse
      belastingplichtige;
    * attach the leftover words to "is voldaan": the other proof must show
      that requirements on the content and form of the inkomensverklaring
      are met.  Those requirements were set by AMvB under a delegation that
      onderdeel N removed, so on this reading there is no such requirement
      left to meet, and the alternative route does not qualify Lena.

    The second reading is one way to give the leftover words an effect.  It
    is not claimed to be the only reading.  What is proved is that the
    printed sentence is not the sentence the amending act wrote, and that
    the two readings differ for Lena.

    Abstractions: residence, taxation in the residence state, "geheel of
    nagenoeg geheel", the request, the statement, the other proof, and the
    inspector's willingness to allow other proof are inputs.  The leftover
    words are modelled only as present or absent in the last sentence. *)

From Stdlib Require Import String Bool.
Open Scope string_scope.

(** Last sentence as written in the replacement text of Stb. 2025, 431
    art. I onderdeel N. *)
Definition ikv_zin_opdracht : string :=
  "De inspecteur kan die belastingplichtige na dat verzoek alsnog de mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b, is voldaan".

(** Words left from the old delegation sentence. *)
Definition ikv_restant : string :=
  " aan de inhoud en de vormgeving van de inkomensverklaring".

(** Last sentence as printed in consolidation 2026-02-21_0, without the
    final period. *)
Definition ikv_zin_consolidatie : string :=
  ikv_zin_opdracht ++ ikv_restant.

Definition ikv_printed_last_sentence : string :=
  "De inspecteur kan die belastingplichtige na dat verzoek alsnog de mogelijkheid bieden op een andere wijze aannemelijk te maken dat aan de voorwaarden, bedoeld in de eerste zin, aanhef en onderdelen a of b, is voldaan aan de inhoud en de vormgeving van de inkomensverklaring".

Theorem ikv_consolidatie_is_opdracht_plus_restant :
  ikv_zin_consolidatie = ikv_printed_last_sentence.
Proof. reflexivity. Qed.

Theorem ikv_qex_zin_wijkt_af :
  ikv_zin_consolidatie <> ikv_zin_opdracht.
Proof. discriminate. Qed.

Theorem ikv_restant_niet_leeg :
  ikv_restant <> "".
Proof. discriminate. Qed.

(** ** Lena *)

Record ikv_geval := {
  ikv_inwoner_en_belast : bool;
  ikv_inkomen_voorwaarde : bool;
  ikv_inspecteur_verzoekt : bool;
  ikv_verklaring_verstrekt : bool;
  ikv_andere_wijze_aannemelijk : bool;
  ikv_inspecteur_biedt_andere_wijze : bool
}.

Definition ikv_lena : ikv_geval := {|
  ikv_inwoner_en_belast := true;
  ikv_inkomen_voorwaarde := true;
  ikv_inspecteur_verzoekt := true;
  ikv_verklaring_verstrekt := false;
  ikv_andere_wijze_aannemelijk := true;
  ikv_inspecteur_biedt_andere_wijze := true
|}.

(** First sentence and the request rule, shared by both readings.
    If the inspector does not request a statement, the statement is not a
    condition (lid 6: "ingeval de inspecteur daarom verzoekt").
    If he requests it and it is provided, the condition is met.
    If he requests it and it is not provided, the last sentence decides. *)
Definition ikv_basis (g : ikv_geval) : option bool :=
  if negb (ikv_inwoner_en_belast g && ikv_inkomen_voorwaarde g) then Some false
  else if negb (ikv_inspecteur_verzoekt g) then Some true
  else if ikv_verklaring_verstrekt g then Some true
  else None.

Definition ikv_andere_route (g : ikv_geval) : bool :=
  ikv_inspecteur_biedt_andere_wijze g && ikv_andere_wijze_aannemelijk g.

(** Shared scheme.  [route_open] says whether the alternative route of
    the last sentence can succeed.  Outside that route the first sentence
    and the request rule decide. *)
Definition ikv_met (route_open : bool) (g : ikv_geval) : bool :=
  match ikv_basis g with
  | Some b => b
  | None => route_open && ikv_andere_route g
  end.

(** Reading that ignores the leftover words: the last sentence allows
    other proof of the conditions of the first sentence. *)
Definition ikv_negeer_restant (g : ikv_geval) : bool := ikv_met true g.

(** Reading that attaches the leftover words: the other proof must show
    compliance with requirements on content and form of the statement.
    [inhoud_vorm_eisen_bestaan] records whether such requirements exist.
    Onderdeel N removed the delegation under which they could be set. *)
Definition ikv_hecht_restant (inhoud_vorm_eisen_bestaan : bool) (g : ikv_geval) : bool :=
  ikv_met inhoud_vorm_eisen_bestaan g.

(** Reading of the amending act: the delegation "kunnen eisen worden
    gesteld aan de inhoud en de vormgeving" was removed, so no such
    requirements are set by that sentence. *)
Definition ikv_inhoud_vorm_eisen_bestaan : bool := false.

Theorem ikv_qex_negeer_kwalificeert :
  ikv_negeer_restant ikv_lena = true.
Proof. reflexivity. Qed.

Theorem ikv_qex_hecht_kwalificeert_niet :
  ikv_hecht_restant ikv_inhoud_vorm_eisen_bestaan ikv_lena = false.
Proof. reflexivity. Qed.

Theorem ikv_qex_twee_lezingen :
  ikv_negeer_restant ikv_lena
  <> ikv_hecht_restant ikv_inhoud_vorm_eisen_bestaan ikv_lena.
Proof. discriminate. Qed.

(** The two readings differ exactly where the statement was requested,
    was not provided, and the alternative route would otherwise succeed,
    if no content-and-form requirements exist. *)
Theorem ikv_lezingen_verschillen_alleen_op_alternatieve_route :
  forall g,
    ikv_inhoud_vorm_eisen_bestaan = false ->
    ikv_negeer_restant g <> ikv_hecht_restant ikv_inhoud_vorm_eisen_bestaan g ->
    ikv_basis g = None /\ ikv_andere_route g = true.
Proof.
  intros g _ H.
  unfold ikv_negeer_restant, ikv_hecht_restant, ikv_met in H.
  destruct (ikv_basis g) as [b|].
  - exfalso. apply H. reflexivity.
  - split; [reflexivity|].
    unfold ikv_inhoud_vorm_eisen_bestaan in H.
    destruct (ikv_andere_route g); [reflexivity | exfalso; apply H; reflexivity].
Qed.

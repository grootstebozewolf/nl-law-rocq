(** * Cycle 7 (2026-12-12), GREEN: art. 1.2 lid 5 Wet IB 2001 points at "dat
      lid" (lid 1) instead of "dat onderdeel".

    Proposed amendment (suggested wetswijziging, see
    docs/cycles/2026-12-12-partner-verpleeghuis-onderdeel.md):

      In artikel 1.2, vijfde lid, eerste volzin, wordt «in dat onderdeel»
      vervangen door: in dat lid.

    "Dat lid" is the last lid named in the sentence: "het eerste lid" ("op
    grond van het eerste lid"), whose aanhef holds the inschrijving "op
    hetzelfde woonadres als de belastingplichtige staat ingeschreven in de
    basisregistratie personen".

    This file proves, on the table of lid 1 of [PartnerOpname]: the amended
    reference finds the partners' inschrijving (the aanhef) in the 2011 and
    the 2026 text; the QEX of the Red file is resolved; and the amended rule
    equals the rule as written whenever one of lid 5's own conditions fails
    (it changes nothing there).  Nothing is claimed about how a court or the
    Belastingdienst reads lid 5 today: the amendment writes down the reading
    the sentence needs to mean anything.  The open-textured conditions
    ("vanwege medische redenen of ouderdom", "verpleeghuis of
    verzorgingshuis") stay explicit inputs of [Geval]. *)

From Stdlib Require Import List Bool.
Import ListNotations.
From NLLaw Require Import PartnerOpname.

(** The referents of "de in dat lid bedoelde inschrijving": every part of
    lid 1, aanhef or onderdeel, that mentions an inschrijving of someone
    satisfying [wie]. *)
Definition referenten_lid (wie : Ingeschrevene -> bool) (l : Lid1) : list Deel :=
  map fst (filter (fun p => match snd p with Some i => wie i | None => false end) l).

(** Lid 5, first and second sentence, with the amended reference. *)
Definition lid5_nieuw (wie : Ingeschrevene -> bool) (l : Lid1) (g : Geval) : bool :=
  negb (match referenten_lid wie l with [] => true | _ => false end)
  && opname_in_huis g && medisch_of_ouderdom g
  && inschrijving_beeindigd_door_opname g
  && negb (derde_partner g) && negb (kennisgeving g).

Definition partner_na_einde_inschrijving_nieuw
    (wie : Ingeschrevene -> bool) (l : Lid1) (g : Geval) : bool :=
  awr_5a g || lid5_nieuw wie l g.

(** The amended reference finds exactly the aanhef, 2011 and 2026. *)
Theorem nieuw_referent_2011 : referenten_lid is_partner lid1_2011 = [Aanhef].
Proof. reflexivity. Qed.

Theorem nieuw_referent_2026 : referenten_lid is_partner lid1_2026 = [Aanhef].
Proof. reflexivity. Qed.

(** The QEX of the Red file is resolved. *)
Theorem nieuw_qex_2011 :
  partner_na_einde_inschrijving_nieuw is_partner lid1_2011 verpleeghuis_geval = true.
Proof. reflexivity. Qed.

Theorem nieuw_qex_2026 :
  partner_na_einde_inschrijving_nieuw is_partner lid1_2026 verpleeghuis_geval = true.
Proof. reflexivity. Qed.

(** Exactly lid 5's own conditions, nothing more: with the partners'
    inschrijving among the referents, the amended rule is art. 5a AWR or
    all five facts. *)
Theorem nieuw_is_5a_of_voorwaarden : forall g,
  partner_na_einde_inschrijving_nieuw is_partner lid1_2026 g
  = awr_5a g || (opname_in_huis g && medisch_of_ouderdom g
                 && inschrijving_beeindigd_door_opname g
                 && negb (derde_partner g) && negb (kennisgeving g)).
Proof. intro g. reflexivity. Qed.

(** Behaviour kept where a condition of lid 5 fails: the partnership then
    ends with the inschrijving exactly as under the current text, i.e. only
    art. 5a AWR counts. *)
Theorem nieuw_behoud_voorwaarde_faalt : forall g,
  (opname_in_huis g = false \/ medisch_of_ouderdom g = false
   \/ inschrijving_beeindigd_door_opname g = false
   \/ derde_partner g = true \/ kennisgeving g = true) ->
  partner_na_einde_inschrijving_nieuw is_partner lid1_2026 g
  = partner_na_einde_inschrijving is_partner lid1_2026 g.
Proof.
  intros g H.
  unfold partner_na_einde_inschrijving_nieuw, partner_na_einde_inschrijving.
  rewrite lid5_nooit_2026.
  assert (lid5_nieuw is_partner lid1_2026 g = false) as ->.
  { unfold lid5_nieuw. simpl.
    destruct H as [H|[H|[H|[H|H]]]]; rewrite ?H; simpl; rewrite ?andb_false_r; reflexivity. }
  reflexivity.
Qed.

(** Behaviour kept for art. 5a AWR partners. *)
Theorem nieuw_behoud_5a_awr : forall g,
  awr_5a g = true ->
  partner_na_einde_inschrijving_nieuw is_partner lid1_2026 g = true.
Proof. intros g H. unfold partner_na_einde_inschrijving_nieuw. rewrite H. reflexivity. Qed.

(** Every referent of the text as written is a referent of the amended
    reference. *)
Lemma referent_blijft : forall wie l,
  referenten wie l <> [] -> referenten_lid wie l <> [].
Proof.
  intros wie l. unfold referenten, referenten_lid.
  induction l as [|[d o] t IH]; intro H; [exact H|].
  destruct o as [i|]; cbn in *.
  - destruct (wie i); cbn in *.
    + discriminate.
    + rewrite andb_false_r in H. cbn in H. apply IH. exact H.
  - apply IH. rewrite andb_false_r in H. cbn in H. exact H.
Qed.

(** The amended rule never says less than the rule as written, in any table
    of lid 1: whatever the facts, if the text as written keeps the
    partnership the amended text does too. *)
Theorem nieuw_niet_minder : forall wie l g,
  partner_na_einde_inschrijving wie l g = true ->
  partner_na_einde_inschrijving_nieuw wie l g = true.
Proof.
  intros wie l g H.
  unfold partner_na_einde_inschrijving in H.
  unfold partner_na_einde_inschrijving_nieuw.
  apply orb_true_iff in H. apply orb_true_iff.
  destruct H as [H|H]; [left; exact H|right].
  unfold lid5_letterlijk in H. unfold lid5_nieuw.
  destruct (referenten wie l) as [|r rs] eqn:Er; [simpl in H; discriminate|].
  assert (Hn : referenten_lid wie l <> []).
  { apply referent_blijft. rewrite Er. discriminate. }
  destruct (referenten_lid wie l) as [|r' rs'] eqn:Er'; [contradiction|].
  simpl in *. exact H.
Qed.

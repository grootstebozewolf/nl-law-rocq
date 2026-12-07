(** * Vinding en schat: art. 5:5 - 5:13 BW.

    Source: BWBR0005288, version 2024-01-01_0 (see [Eigendom.v], sources/).

    Summary of the text (see sources/ for the full wording):
    - 5:5 lid 1: who finds an "onbeheerde zaak" and takes it must
      a. report it to the designated municipal official "met bekwame spoed",
         unless he immediately told the person he could regard as owner or
         as entitled to receive it;
      b. if found in a house, building or vehicle, also tell the occupant /
         operator "met bekwame spoed", unless exempt under a, slot;
      c. hand it over into the custody of the municipality if it demands so.
      Lid 3: until he hands it to a municipality, he must keep it himself.
    - 5:6 lid 1: the finder who met 5:5 lid 1 acquires ownership "één jaar na
      de in artikel 5 lid 1 onder a bedoelde aangifte of mededeling",
      provided the thing is then still in his or the municipality's power.
      Lid 2: non-valuable things (AMvB, 5:12 b) given into municipal custody
      not on its demand: lid 1 does not apply; the mayor may sell, give away
      or destroy after three months.  Lid 3: in custody, neither lid 1 nor
      lid 2: same power after one year.  Lid 4: none of this if the owner
      (or another entitled person) reports to the custodian before the term
      expires (in lid 2 and 3 cases also later, while the municipality can
      still reasonably make it available).
    - 5:7: a finder in a house/space may hand it to the occupant/operator at
      once; his legal position passes, but no right to a reward.
    - 5:8: the mayor's powers for perishable things (lid 1-2) and for found
      animals after two weeks in custody (lid 3); proceeds replace the
      thing (lid 4).
    - 5:9: money: the municipality owes only an equal amount, and that
      obligation lapses as soon as the mayor would have been entitled to sell.
    - 5:10 lid 1: who claims the thing pays the costs of custody, upkeep and
      tracing; until then custody may be withheld; not paid within a month
      after being told the costs: deemed to have given up his right.
      Lid 2: a finder who met his duties has, "naar omstandigheden", a right
      to a reasonable reward.
    - 5:11: a finder who became owner under 5:6 lid 1 of a thing in municipal
      custody and does not report within one month after his acquisition:
      the mayor may sell, give away or destroy it.
    - 5:12: delegation to an AMvB (not modelled).
    - 5:13: a treasure belongs in equal shares to its discoverer and to the
      owner of the immovable or movable in which it is found (lid 1);
      definition (lid 2); duty to report (lid 3).

    Inputs: "met bekwame spoed", "terstond", "onbeheerd", "van waarde",
    "niet-kostbaar" (AMvB list), whether the thing is still in the finder's
    or the municipality's power, the reasonableness of a reward, and the
    exceptions of 5:8 lid 3.  Dates use [Termijnen]: a term of a year or of
    months ends at the end of the corresponding date ([jaar_na],
    [maanden_na]) and has expired from the next day ([verstreken]). *)
From Stdlib Require Import Bool ZArith Lia.
From NLLaw Require Import Termijnen Eigendom.
Open Scope Z_scope.

(** The first report under 5:5 lid 1 onder a. *)
Inductive MeldingA :=
  | Aangifte (datum : Datum) (met_bekwame_spoed : bool)
  | MededelingEigenaar (datum : Datum) (terstond : bool)
  | GeenMelding.

Record Vondst := mkVondst {
  melding_a : MeldingA;
  in_woning_gebouw_vervoermiddel : bool;      (** 5:5 lid 1 b *)
  mededeling_b_met_bekwame_spoed : bool;      (** 5:5 lid 1 b, lid 2 tweede zin *)
  gemeente_vordert_bewaring : bool;           (** 5:5 lid 1 c *)
  bewaring_gemeente : option Datum;           (** day of inbewaringgeving *)
  op_vordering_gemeente : bool;               (** custody given on the municipality's demand *)
  niet_kostbaar : bool;                       (** listed under 5:12 b, input *)
  in_macht_bij_termijn : bool;                (** 5:6 lid 1 "mits", input *)
  aanmelding_rechthebbende : option Datum     (** 5:6 lid 4: owner or entitled person reports *)
}.

Definition melddatum (v : Vondst) : option Datum :=
  match melding_a v with
  | Aangifte d _ | MededelingEigenaar d _ => Some d
  | GeenMelding => None
  end.

(** ** Art. 5:5 lid 1 *)
Definition plicht_a (v : Vondst) : bool :=
  match melding_a v with
  | Aangifte _ s => s
  | MededelingEigenaar _ t => t
  | GeenMelding => false
  end.

(** "tenzij hij krachtens het bepaalde onder a, slot ook niet tot aangifte
    verplicht was": the immediate notice to the presumed owner also
    exempts from b. *)
Definition vrijgesteld_a_slot (v : Vondst) : bool :=
  match melding_a v with MededelingEigenaar _ t => t | _ => false end.

Definition plicht_b (v : Vondst) : bool :=
  negb (in_woning_gebouw_vervoermiddel v) || mededeling_b_met_bekwame_spoed v
  || vrijgesteld_a_slot v.

Definition plicht_c (v : Vondst) : bool :=
  negb (gemeente_vordert_bewaring v)
  || match bewaring_gemeente v with Some _ => true | None => false end.

Definition voldaan_5_5_lid1 (v : Vondst) : bool := plicht_a v && plicht_b v && plicht_c v.

(** ** Art. 5:6 *)

(** Lid 2 applies: non-valuable thing given into custody not on demand. *)
Definition lid2_5_6 (v : Vondst) : bool :=
  match bewaring_gemeente v with
  | Some _ => negb (op_vordering_gemeente v) && niet_kostbaar v
  | None => false
  end.

(** End of the lid 1 term: one year after the report of 5:5 lid 1 a. *)
Definition einde_lid1 (v : Vondst) : option Datum :=
  match melddatum v with Some m => Some (jaar_na m) | None => None end.

(** Lid 4 for lid 1: the entitled person reported before the term expired. *)
Definition tijdig_aangemeld (einde : Datum) (v : Vondst) : bool :=
  match aanmelding_rechthebbende v with
  | Some a => datum_leb a einde
  | None => false
  end.

(** Lid 1 with lid 2 and lid 4: is the finder owner on day t? *)
Definition vinder_eigenaar_op (v : Vondst) (t : Datum) : bool :=
  match einde_lid1 v with
  | Some e => voldaan_5_5_lid1 v && in_macht_bij_termijn v && negb (lid2_5_6 v)
              && negb (tijdig_aangemeld e v) && verstreken e t
  | None => false
  end.

(** Not before the year has passed. *)
Theorem vinder_niet_binnen_jaar_5_6_lid1 : forall v m t,
  melddatum v = Some m -> datum_leb t (jaar_na m) = true -> vinder_eigenaar_op v t = false.
Proof.
  intros v m t Hm Ht. unfold vinder_eigenaar_op, einde_lid1. rewrite Hm.
  unfold verstreken, datum_ltb. rewrite Ht. simpl. rewrite andb_false_r. reflexivity.
Qed.

(** After the year, if all conditions hold, the finder is owner. *)
Theorem vinder_wordt_eigenaar_5_6_lid1 : forall v m t,
  melddatum v = Some m -> voldaan_5_5_lid1 v = true -> in_macht_bij_termijn v = true ->
  lid2_5_6 v = false -> tijdig_aangemeld (jaar_na m) v = false ->
  verstreken (jaar_na m) t = true -> vinder_eigenaar_op v t = true.
Proof.
  intros v m t Hm H1 H2 H3 H4 H5. unfold vinder_eigenaar_op, einde_lid1.
  rewrite Hm, H1, H2, H3, H4, H5. reflexivity.
Qed.

(** And stays owner later (the date test is monotone). *)
Theorem vinder_blijft_eigenaar_5_6 : forall v t t',
  vinder_eigenaar_op v t = true -> datum_leb t t' = true -> vinder_eigenaar_op v t' = true.
Proof.
  intros v t t' H Htt'. unfold vinder_eigenaar_op in *.
  destruct (einde_lid1 v) as [e|]; [|discriminate].
  apply andb_true_iff in H as [H Hv]. rewrite H. simpl.
  exact (verstreken_monotoon e t t' Hv Htt').
Qed.

(** Without a report under 5:5 lid 1 a, never. *)
Theorem geen_melding_geen_eigendom_5_6 : forall v t,
  melding_a v = GeenMelding -> vinder_eigenaar_op v t = false.
Proof. intros v t H. unfold vinder_eigenaar_op, einde_lid1, melddatum. rewrite H. reflexivity. Qed.

(** A report that was not "met bekwame spoed" does not satisfy 5:5 lid 1. *)
Theorem trage_aangifte_geen_eigendom_5_6 : forall v d t,
  melding_a v = Aangifte d false -> vinder_eigenaar_op v t = false.
Proof.
  intros v d t H. unfold vinder_eigenaar_op, einde_lid1, melddatum, voldaan_5_5_lid1, plicht_a.
  rewrite H. reflexivity.
Qed.

(** Lid 4: if the owner reports in time, the finder never acquires. *)
Theorem rechthebbende_tijdig_5_6_lid4 : forall v m a t,
  melddatum v = Some m -> aanmelding_rechthebbende v = Some a ->
  datum_leb a (jaar_na m) = true -> vinder_eigenaar_op v t = false.
Proof.
  intros v m a t Hm Ha Hle. unfold vinder_eigenaar_op, einde_lid1. rewrite Hm.
  unfold tijdig_aangemeld. rewrite Ha, Hle. simpl. rewrite !andb_false_r. reflexivity.
Qed.

(** Lid 2 excludes lid 1. *)
Theorem lid2_sluit_lid1_uit_5_6 : forall v t,
  lid2_5_6 v = true -> vinder_eigenaar_op v t = false.
Proof.
  intros v t H. unfold vinder_eigenaar_op. destruct (einde_lid1 v); [|reflexivity].
  rewrite H. simpl. rewrite andb_false_r. reflexivity.
Qed.

(** The mayor's power under lid 2 and lid 3 (to sell, give away or
    destroy).  [nog_beschikbaar]: lid 4, in the cases of lid 2 and 3 the
    entitled person may still report after the term, while the municipality
    can reasonably still make the thing available (input). *)
Definition lid1_toepasselijk (v : Vondst) : bool :=
  match melddatum v with
  | Some _ => voldaan_5_5_lid1 v && in_macht_bij_termijn v && negb (lid2_5_6 v)
  | None => false
  end.

Definition burgemeester_bevoegd_op (v : Vondst) (nog_beschikbaar : bool) (t : Datum) : bool :=
  match bewaring_gemeente v with
  | None => false
  | Some b =>
      let einde := if lid2_5_6 v then maanden_na 3 b else jaar_na b in
      (lid2_5_6 v || negb (lid1_toepasselijk v))
      && verstreken einde t
      && negb (tijdig_aangemeld einde v)
      && negb (match aanmelding_rechthebbende v with Some _ => nog_beschikbaar | None => false end)
  end.

(** Lid 2: for non-valuable things the mayor's power arises after three
    months; and the finder then never acquires. *)
Theorem niet_kostbaar_drie_maanden_5_6_lid2 : forall v b t,
  bewaring_gemeente v = Some b -> lid2_5_6 v = true ->
  aanmelding_rechthebbende v = None -> verstreken (maanden_na 3 b) t = true ->
  burgemeester_bevoegd_op v false t = true /\ vinder_eigenaar_op v t = false.
Proof.
  intros v b t Hb H2 Ha Ht. split; [|apply lid2_sluit_lid1_uit_5_6; exact H2].
  unfold burgemeester_bevoegd_op, tijdig_aangemeld. rewrite Hb, H2, Ha, Ht. reflexivity.
Qed.

(** The finder's ownership and the mayor's lid 2/3 power never coexist. *)
Theorem vinder_of_burgemeester_5_6 : forall v nb t,
  vinder_eigenaar_op v t = true -> burgemeester_bevoegd_op v nb t = false.
Proof.
  intros v nb t H. unfold vinder_eigenaar_op, einde_lid1 in H.
  unfold burgemeester_bevoegd_op, lid1_toepasselijk.
  destruct (melddatum v) as [m|]; [|discriminate].
  destruct (voldaan_5_5_lid1 v), (in_macht_bij_termijn v), (lid2_5_6 v); simpl in *;
    try discriminate; destruct (bewaring_gemeente v); reflexivity.
Qed.

(** ** Art. 5:7: handing over to the occupant transfers the finder's
    position; no reward. *)
Definition beloningsrecht_5_10_lid2 (v : Vondst) (afgegeven_5_7 : bool) : bool :=
  voldaan_5_5_lid1 v && negb afgegeven_5_7.

Theorem geen_beloning_na_afgifte_5_7 : forall v, beloningsrecht_5_10_lid2 v true = false.
Proof. intros v. unfold beloningsrecht_5_10_lid2. rewrite andb_false_r. reflexivity. Qed.

(** Lid 2 of 5:10 gives a right "naar omstandigheden" to a reasonable reward:
    the amount is an input; the model only fixes who may have the right. *)
Theorem beloning_vereist_plichten_5_10_lid2 : forall v a,
  voldaan_5_5_lid1 v = false -> beloningsrecht_5_10_lid2 v a = false.
Proof. intros v a H. unfold beloningsrecht_5_10_lid2. rewrite H. reflexivity. Qed.

(** ** Art. 5:8 lid 3: a found animal may be transferred by the mayor after
    two weeks in municipal custody; earlier only if keeping it is
    disproportionately costly or killing is medically required (inputs). *)
Definition dier_bevoegd_5_8_lid3 (in_bewaring t : Datum) (uitzondering : bool) : bool :=
  uitzondering || dagen_verlopen 14 in_bewaring t.

Theorem dier_twee_weken_5_8_lid3 :
  dier_bevoegd_5_8_lid3 (mkDatum 2026 12 18) (mkDatum 2026 12 31) false = false
  /\ dier_bevoegd_5_8_lid3 (mkDatum 2026 12 18) (mkDatum 2027 1 1) false = true
  /\ dier_bevoegd_5_8_lid3 (mkDatum 2028 2 20) (mkDatum 2028 3 5) false = true
  /\ dier_bevoegd_5_8_lid3 (mkDatum 2027 2 20) (mkDatum 2027 3 5) false = false.
Proof. repeat split; reflexivity. Qed.

(** ** Art. 5:9: money in custody.  The municipality owes an equal amount to
    whoever can claim it, until the mayor would have been entitled to sell.
    Only the sale powers of 5:6 lid 2/3 are counted, not those of 5:8 or
    5:11 (partial). *)
Definition gemeente_schuldig_5_9 (v : Vondst) (nb : bool) (t : Datum) : bool :=
  negb (burgemeester_bevoegd_op v nb t).

(** By construction: the debt lapses once the mayor may sell. *)
Theorem geldschuld_vervalt_5_9 : forall v nb t,
  burgemeester_bevoegd_op v nb t = true -> gemeente_schuldig_5_9 v nb t = false.
Proof. intros v nb t H. unfold gemeente_schuldig_5_9. rewrite H. reflexivity. Qed.

(** ** Art. 5:10 lid 1: costs. *)
(** Deemed to have given up the right: not paid within one month after the
    costs were stated to him. *)
Definition geacht_prijsgegeven_5_10 (opgave : Datum) (betaald : option Datum) (t : Datum) : bool :=
  verstreken (maanden_na 1 opgave) t
  && match betaald with
     | Some b => negb (datum_leb b (maanden_na 1 opgave))
     | None => true
     end.

Theorem tijdig_betaald_5_10 : forall o b t,
  datum_leb b (maanden_na 1 o) = true -> geacht_prijsgegeven_5_10 o (Some b) t = false.
Proof. intros o b t H. unfold geacht_prijsgegeven_5_10. rewrite H, andb_false_r. reflexivity. Qed.

(** The custodian may withhold the thing until the costs are paid. *)
Definition opschorting_5_10 (kosten betaald : Z) : bool := betaald <? kosten.

Theorem opschorting_eindigt_5_10 : forall k b, k <= b -> opschorting_5_10 k b = false.
Proof. intros k b H. unfold opschorting_5_10. apply Z.ltb_ge. exact H. Qed.

(** ** Art. 5:11: the new owner of a thing in municipal custody must come
    for it within a month after his acquisition.  The acquisition is dated
    at the end of the 5:6 lid 1 year ([jaar_na m]; interpretive). *)
Definition burgemeester_bevoegd_5_11 (m : Datum) (aanmelding : option Datum) (t : Datum) : bool :=
  let einde := maanden_na 1 (jaar_na m) in
  verstreken einde t
  && match aanmelding with Some a => negb (datum_leb a einde) | None => true end.

Theorem vinder_tijdig_5_11 : forall m a t,
  datum_leb a (maanden_na 1 (jaar_na m)) = true -> burgemeester_bevoegd_5_11 m (Some a) t = false.
Proof. intros m a t H. unfold burgemeester_bevoegd_5_11. rewrite H, andb_false_r. reflexivity. Qed.

(** ** Art. 5:13: schat *)

(** Lid 2: "een zaak van waarde, die zolang verborgen is geweest dat
    daardoor de eigenaar niet meer kan worden opgespoord" (both inputs). *)
Definition is_schat (van_waarde zo_lang_verborgen : bool) : bool := van_waarde && zo_lang_verborgen.

Section Schat.
Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

(** Lid 1: equal shares to the discoverer and to the owner of the
    (im)movable in which it is found; if they are the same person, he owns
    it alone. *)
Definition schat_5_13 (ontdekker eigenaar_vindplaats : Persoon) : Eigenaarschap Persoon :=
  if persoon_eq_dec ontdekker eigenaar_vindplaats then Alleen ontdekker
  else Mede ((ontdekker, 1) :: (eigenaar_vindplaats, 1) :: nil).

Theorem schat_gelijke_delen_5_13_lid1 : forall o e,
  o <> e -> schat_5_13 o e = Mede ((o, 1) :: (e, 1) :: nil).
Proof. intros o e H. unfold schat_5_13. destruct (persoon_eq_dec o e); [contradiction|reflexivity]. Qed.

Theorem schat_eigen_grond_5_13_lid1 : forall o, schat_5_13 o o = Alleen o.
Proof. intros o. unfold schat_5_13. destruct (persoon_eq_dec o o); [reflexivity|contradiction]. Qed.

(** Only these two persons share; a tenant of the land who did not discover
    it gets nothing, a tenant who did gets half. *)
Theorem schat_geen_derde_5_13 : forall o e p,
  is_gerechtigd (schat_5_13 o e) p -> p = o \/ p = e.
Proof.
  intros o e p [H|[a [w [H [Hin _]]]]]; unfold schat_5_13 in H;
    destruct (persoon_eq_dec o e); try discriminate.
  - injection H as ->. left. reflexivity.
  - injection H as <-. destruct Hin as [E|[E|[]]]; injection E as -> _; auto.
Qed.

End Schat.

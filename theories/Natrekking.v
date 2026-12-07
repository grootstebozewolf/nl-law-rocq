(** * Natrekking, vermenging, zaaksvorming: art. 5:14 - 5:16 BW;
      extent of land ownership: art. 5:20.

    Source: BWBR0005288, version 2024-01-01_0 (see [Eigendom.v], sources/).

    Art. 5:14 lid 1: the ownership of a movable that becomes a bestanddeel
      of another movable "die als hoofdzaak is aan te merken" passes to the
      owner of that hoofdzaak.
    Art. 5:14 lid 2: if neither is a hoofdzaak and they belong to different
      owners, these become co-owners of the new thing, "ieder voor een
      aandeel evenredig aan de waarde van de zaak".
    Art. 5:14 lid 3: the hoofdzaak is the thing "waarvan de waarde die van
      de andere zaak aanmerkelijk overtreft of die volgens verkeersopvatting
      als zodanig wordt beschouwd".
    Art. 5:15: vermenging: 5:14 applies "van overeenkomstige toepassing".
    Art. 5:16: zaaksvorming (lid 1: new thing belongs to the owner of the
      materials, several owners: 5:14/5:15; lid 2: whoever forms or has
      formed a thing "voor zichzelf" out of materials not (all) his becomes
      owner, "tenzij de kosten van de vorming dit wegens hun geringe omvang
      niet rechtvaardigen"; lid 3: also for processing substances and
      growing plants).

    NOTE on the text: 5:14 - 5:16 contain NO compensation rule (the
    losing owner's claim comes from elsewhere, e.g. art. 6:212, not
    modelled), and 5:16 makes NO distinction between good and bad faith.

    Inputs: whether something becomes a bestanddeel (art. 3:4), the values,
    when a value "aanmerkelijk overtreft" ([aanmerkelijk]), the
    verkeersopvatting on the hoofdzaak, and whether the costs of formation
    are too slight. *)
From Stdlib Require Import List Bool ZArith Lia.
From NLLaw Require Import Eigendom.
Import ListNotations.
Open Scope Z_scope.

(** Outcome of the hoofdzaak test of 5:14 lid 3 for two things. *)
Inductive Hoofd := EersteHoofd | TweedeHoofd | GeenHoofd | Strijdig.

Section Natrekking.

Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

(** [aanmerkelijk a b]: value a "aanmerkelijk overtreft" value b (input).
    [vo]: the verkeersopvatting designates the first ([Some true]) or the
    second ([Some false]) thing as hoofdzaak, or neither ([None]).
    The two grounds are joined by "of": each suffices.  When they point to
    different things the text gives no answer: [Strijdig]. *)
Definition hoofdzaak_5_14_lid3 (aanmerkelijk : Z -> Z -> bool) (vo : option bool) (w1 w2 : Z) : Hoofd :=
  let c1 := aanmerkelijk w1 w2 || match vo with Some true => true | _ => false end in
  let c2 := aanmerkelijk w2 w1 || match vo with Some false => true | _ => false end in
  match c1, c2 with
  | true, false => EersteHoofd
  | false, true => TweedeHoofd
  | false, false => GeenHoofd
  | true, true => Strijdig
  end.

(** A sensible [aanmerkelijk] is asymmetric. *)
Definition asymmetrisch (aanmerkelijk : Z -> Z -> bool) : Prop :=
  forall a b, aanmerkelijk a b = true -> aanmerkelijk b a = false.

(** With an asymmetric value test and no verkeersopvatting, the two grounds
    never conflict. *)
Theorem waarde_alleen_niet_strijdig : forall am w1 w2,
  asymmetrisch am -> hoofdzaak_5_14_lid3 am None w1 w2 <> Strijdig.
Proof.
  intros am w1 w2 Ha. unfold hoofdzaak_5_14_lid3. simpl. rewrite !orb_false_r.
  destruct (am w1 w2) eqn:E; [rewrite (Ha _ _ E)|destruct (am w2 w1)]; discriminate.
Qed.

(** But the text can be inconsistent: the value test may point to one thing
    and the verkeersopvatting to the other (lid 3 "of").  Then 5:14 does not
    say who owns the result. *)
Theorem strijdige_gronden_5_14_lid3 : forall am w1 w2,
  am w1 w2 = true -> hoofdzaak_5_14_lid3 am (Some false) w1 w2 = Strijdig.
Proof. intros am w1 w2 H. unfold hoofdzaak_5_14_lid3. simpl. rewrite H, orb_true_r. reflexivity. Qed.

(** Ownership of the united thing: things of owners o1 (value w1) and o2
    (value w2).  [None]: the text does not determine the owner ([Strijdig]). *)
Definition natrekking_5_14 (o1 o2 : Persoon) (w1 w2 : Z) (h : Hoofd)
  : option (Eigenaarschap Persoon) :=
  if persoon_eq_dec o1 o2 then Some (Alleen o1) else
  match h with
  | EersteHoofd => Some (Alleen o1)
  | TweedeHoofd => Some (Alleen o2)
  | GeenHoofd => Some (Mede [(o1, w1); (o2, w2)])
  | Strijdig => None
  end.

(** Lid 1: the owner of the hoofdzaak becomes owner of the whole. *)
Theorem hoofdzaak_eigenaar_5_14_lid1 : forall am vo o1 o2 w1 w2,
  hoofdzaak_5_14_lid3 am vo w1 w2 = TweedeHoofd ->
  natrekking_5_14 o1 o2 w1 w2 (hoofdzaak_5_14_lid3 am vo w1 w2) = Some (Alleen o2).
Proof.
  intros am vo o1 o2 w1 w2 H. rewrite H. unfold natrekking_5_14.
  destruct (persoon_eq_dec o1 o2) as [->|]; reflexivity.
Qed.

(** The value ground alone suffices (with an asymmetric test and no
    contrary verkeersopvatting). *)
Theorem waarde_bepaalt_hoofdzaak_5_14_lid3 : forall am w1 w2,
  asymmetrisch am -> am w2 w1 = true ->
  hoofdzaak_5_14_lid3 am None w1 w2 = TweedeHoofd.
Proof.
  intros am w1 w2 Ha H. unfold hoofdzaak_5_14_lid3. simpl.
  rewrite !orb_false_r, H, (Ha _ _ H). reflexivity.
Qed.

(** Lid 2: co-ownership with shares proportional to the values: the
    shares are exactly the values (by construction), and each co-owner's
    fraction is his value over the total. *)
Theorem mede_eigendom_5_14_lid2 : forall o1 o2 w1 w2,
  o1 <> o2 ->
  natrekking_5_14 o1 o2 w1 w2 GeenHoofd = Some (Mede [(o1, w1); (o2, w2)]).
Proof. intros o1 o2 w1 w2 Hne. unfold natrekking_5_14. destruct (persoon_eq_dec o1 o2); [contradiction|reflexivity]. Qed.

(** Nobody else: the united thing belongs only to the former owners. *)
Theorem geen_derde_5_14 : forall o1 o2 w1 w2 h e p,
  natrekking_5_14 o1 o2 w1 w2 h = Some e -> is_gerechtigd e p -> p = o1 \/ p = o2.
Proof.
  intros o1 o2 w1 w2 h e p Hn Hg. unfold natrekking_5_14 in Hn.
  destruct (persoon_eq_dec o1 o2) as [->|];
  [injection Hn as <-; destruct Hg as [H|[a [w [H _]]]]; [left; congruence|discriminate]|].
  destruct h; try discriminate; injection Hn as <-;
    destruct Hg as [H|[a [w [H [Hin _]]]]]; try (injection H as ->; auto); try discriminate.
  injection H as <-. destruct Hin as [E|[E|[]]]; injection E as -> _; auto.
Qed.

(** Same owner: nothing changes, whatever the hoofdzaak. *)
Theorem zelfde_eigenaar_5_14 : forall o w1 w2 h,
  natrekking_5_14 o o w1 w2 h = Some (Alleen o).
Proof. intros. unfold natrekking_5_14. destruct (persoon_eq_dec o o); [reflexivity|contradiction]. Qed.

(** ** Art. 5:15: vermenging uses 5:14 "van overeenkomstige toepassing";
    in the model it is the same function (by construction). *)
Definition vermenging_5_15 := natrekking_5_14.

(** ** Art. 5:16: zaaksvorming *)
Record Vorming := mkVorming {
  (** the person for whom the thing is formed: who forms it "voor zichzelf"
      or has it formed ("doet vormen") *)
  voor_wie : Persoon;
  (** the materials, with owner and value *)
  materialen : list (Persoon * Z);
  (** input: the costs of the formation justify the acquisition (not "wegens
      hun geringe omvang" insufficient) *)
  kosten_rechtvaardigen : bool;
  (** input for lid 1, several owners: index of a material that is the
      hoofdzaak in the sense of 5:14 lid 3, if any *)
  hoofdmateriaal : option nat
}.

Definition alle_van (o : Persoon) (l : list (Persoon * Z)) : bool :=
  forallb (fun pw => if persoon_eq_dec (fst pw) o then true else false) l.

(** Lid 1: one owner of all materials: he owns the new thing; several:
    5:14 / 5:15 (hoofdzaak-owner, else co-ownership by value). *)
Definition vorming_lid1 (v : Vorming) : Eigenaarschap Persoon :=
  match materialen v with
  | [] => Niemand
  | (o, _) :: _ =>
      if alle_van o (materialen v) then Alleen o
      else match hoofdmateriaal v with
           | Some i => match nth_error (materialen v) i with
                       | Some (oi, _) => Alleen oi
                       | None => Mede (materialen v)
                       end
           | None => Mede (materialen v)
           end
  end.

Definition vorming_5_16 (v : Vorming) : Eigenaarschap Persoon :=
  if negb (alle_van (voor_wie v) (materialen v)) && kosten_rechtvaardigen v
  then Alleen (voor_wie v)          (* lid 2 *)
  else vorming_lid1 v.              (* lid 1 *)

(** Lid 2: forming for oneself out of (partly) someone else's materials. *)
Theorem vorming_voor_zichzelf_5_16_lid2 : forall v,
  alle_van (voor_wie v) (materialen v) = false -> kosten_rechtvaardigen v = true ->
  vorming_5_16 v = Alleen (voor_wie v).
Proof. intros v H1 H2. unfold vorming_5_16. rewrite H1, H2. reflexivity. Qed.

(** Lid 2, "tenzij": if the costs are too slight, lid 1 decides. *)
Theorem geringe_kosten_5_16_lid2 : forall v,
  kosten_rechtvaardigen v = false -> vorming_5_16 v = vorming_lid1 v.
Proof. intros v H. unfold vorming_5_16. rewrite H, andb_false_r. reflexivity. Qed.

Lemma alle_van_cons : forall o w l, alle_van o ((o, w) :: l) = alle_van o l.
Proof. intros. unfold alle_van. simpl. destruct (persoon_eq_dec o o); [reflexivity|contradiction]. Qed.

(** Lid 1: materials all of o, and lid 2 does not apply: o owns. *)
Theorem eigen_materiaal_5_16_lid1 : forall v o,
  materialen v <> [] -> alle_van o (materialen v) = true ->
  (voor_wie v = o \/ kosten_rechtvaardigen v = false) ->
  vorming_5_16 v = Alleen o.
Proof.
  intros v o Hne Hall Hlid2. unfold vorming_5_16.
  assert (Hl1 : vorming_lid1 v = Alleen o).
  { unfold vorming_lid1. destruct (materialen v) as [|[o' w] l] eqn:E; [contradiction|].
    assert (o' = o) as ->.
    { unfold alle_van in Hall. simpl in Hall. destruct (persoon_eq_dec o' o); [assumption|discriminate]. }
    rewrite Hall. reflexivity. }
  destruct Hlid2 as [<-|Hk].
  - rewrite Hall. simpl. exact Hl1.
  - rewrite Hk, andb_false_r. exact Hl1.
Qed.

(** No good-faith condition: [Vorming] has no field for it, because
    5:16 has none.  A thief who carves a statue for himself out of stolen
    marble is owner by the text of lid 2 when the costs justify it (see
    [beeld_dief_eigenaar] in [EigendomVoorbeelden]); his liability lies elsewhere. *)

End Natrekking.

(** ** Art. 5:20: what land ownership covers *)
Section Grond.
Context {Persoon : Type}.

(** Lid 1 a-f.  Conditions in the text are inputs on the constructors. *)
Inductive Onderdeel :=
  | Bovengrond                                          (** a *)
  | Aardlagen                                           (** b *)
  | Grondwater (aan_oppervlakte_door_bron_put_pomp : bool)    (** c *)
  | Water (open_gemeenschap_met_ander_erf : bool)       (** d *)
  | GebouwWerk (duurzaam_verenigd : bool) (bestanddeel_ander_onroerend : bool) (** e *)
  | Beplanting (met_grond_verenigd : bool)              (** f *)
  | Net (bevoegde_aanlegger : Persoon).                 (** lid 2 *)

(** [Some p]: by 5:20, p owns it; [None]: 5:20 does not assign it to the
    land owner (other rules decide).  "Voor zover de wet niet anders
    bepaalt" (lid 1, opening words) is not further modelled beyond lid 2. *)
Definition eigenaar_5_20 (grondeigenaar : Persoon) (o : Onderdeel) : option Persoon :=
  match o with
  | Bovengrond | Aardlagen => Some grondeigenaar
  | Grondwater b => if b then Some grondeigenaar else None
  | Water open => if open then None else Some grondeigenaar
  | GebouwWerk duurzaam ander => if duurzaam && negb ander then Some grondeigenaar else None
  | Beplanting verenigd => if verenigd then Some grondeigenaar else None
  | Net a => Some a
  end.

(** Lid 1 sub f: a planting united with the land belongs to the land owner;
    the text does not ask who planted it or in what faith. *)
Theorem beplanting_5_20_lid1_f : forall g, eigenaar_5_20 g (Beplanting true) = Some g.
Proof. reflexivity. Qed.

(** Lid 2: a network belongs to its authorised constructor, not to the land
    owner, even when laid in someone else's land. *)
Theorem net_5_20_lid2 : forall g a, eigenaar_5_20 g (Net a) = Some a.
Proof. reflexivity. Qed.

(** Lid 1 sub e: a building that is a bestanddeel of someone else's
    immovable is not covered, however durably it is attached. *)
Theorem gebouw_van_ander_5_20_lid1_e : forall g d, eigenaar_5_20 g (GebouwWerk d true) = None.
Proof. intros g [|]; reflexivity. Qed.

End Grond.

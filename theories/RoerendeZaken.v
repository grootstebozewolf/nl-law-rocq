(** * Eigendom van roerende zaken: acquisition and loss, art. 5:4, 5:18,
      5:19 BW (Boek 5, Titel 2), on top of the possession model.

    Source: BWBR0005288, version 2024-01-01_0 (see [Eigendom.v], sources/).

    Art. 5:4: "Hij die een aan niemand toebehorende roerende zaak in bezit
      neemt, verkrijgt daarvan de eigendom."
    Art. 5:18: "De eigendom van een roerende zaak wordt verloren, wanneer de
      eigenaar het bezit prijsgeeft met het oogmerk om zich van de eigendom
      te ontdoen."
    Art. 5:19 lid 1: tame animals: lost when, having left the owner's power,
      they have become feral.  Lid 2: other animals: lost when they gain
      their freedom and the owner does not immediately try to recapture
      them or gives up trying.

    The state pairs the holding chains of [Bezit] with an ownership map.
    "In bezit nemen" is the 3:113 event [Inbezitneming]; "het bezit
    prijsgeven" is the 3:117 event [Prijsgeven].  Inputs: which goods are
    movable (art. 3:3), the oogmerk of 5:18, and the animal facts of 5:19.
    Vinding (5:5 - 5:13) is in [Vinding.v]; natrekking in [Natrekking.v]. *)
From Stdlib Require Import List Bool.
From NLLaw Require Import Bezit Eigendom.
Import ListNotations.

Section Roerend.

Context {Persoon Goed : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).
Context (goed_eq_dec : forall x y : Goed, {x = y} + {x <> y}).
Context (soort : Goed -> Soort).
Context (roerend : Goed -> bool).   (** art. 3:3, input *)

Record Stand := mkStand {
  bezitstand : @Toestand Persoon Goed;
  eigendom : Goed -> Eigenaarschap Persoon
}.

Definition zet_eig (eig : Goed -> Eigenaarschap Persoon) (g : Goed) (e : Eigenaarschap Persoon) :=
  fun x => if goed_eq_dec x g then e else eig x.

Definition is_niemand (e : Eigenaarschap Persoon) : bool :=
  match e with Niemand => true | _ => false end.

Definition is_alleen (p : Persoon) (e : Eigenaarschap Persoon) : bool :=
  match e with Alleen q => if persoon_eq_dec q p then true else false | _ => false end.

Definition stapB := stap persoon_eq_dec goed_eq_dec soort.

Lemma zet_eig_eq : forall eig g e, zet_eig eig g e g = e.
Proof. intros. unfold zet_eig. destruct (goed_eq_dec g g); [reflexivity|contradiction]. Qed.

Lemma zet_eig_neq : forall eig g e x, x <> g -> zet_eig eig g e x = eig x.
Proof. intros. unfold zet_eig. destruct (goed_eq_dec x g); [contradiction|reflexivity]. Qed.

(** ** Art. 5:4 *)

(** Taking possession (3:113); if the thing is a movable that belongs to
    nobody and the taker is bezitter afterwards, he becomes owner. *)
Definition inbezitneming_5_4 (st : Stand) (p : Persoon) (g : Goed) (gt : bool) : Stand :=
  let s' := stapB (bezitstand st) (Inbezitneming p g gt) in
  mkStand s'
    (if roerend g && is_niemand (eigendom st g) && is_laatste persoon_eq_dec p (keten s' g)
     then zet_eig (eigendom st) g (Alleen p) else eigendom st).

Theorem occupatie_5_4 : forall st p g gt,
  roerend g = true -> eigendom st g = Niemand -> ~ In p (keten (bezitstand st) g) ->
  let st' := inbezitneming_5_4 st p g gt in
  eigendom st' g = Alleen p /\ onmiddellijk_bezit (bezitstand st') p g.
Proof.
  intros st p g gt Hr Hn Hp st'. subst st'.
  destruct (inbezitneming_3_113 persoon_eq_dec goed_eq_dec soort (bezitstand st) p g gt Hp)
    as [Hk [Ho _]].
  fold stapB in Hk, Ho. unfold inbezitneming_5_4. cbn [eigendom bezitstand].
  split; [|exact Ho].
  rewrite Hr, Hn, Hk. unfold is_laatste. simpl. destruct (persoon_eq_dec p p); [|contradiction].
  apply zet_eig_eq.
Qed.

(** Taking possession of something that belongs to someone (theft, or
    finding a lost thing) gives possession but never ownership by 5:4. *)
Theorem geen_eigendom_door_inbezitneming_van_andermans_zaak : forall st p g gt,
  eigendom st g <> Niemand -> eigendom (inbezitneming_5_4 st p g gt) = eigendom st.
Proof.
  intros st p g gt Hn. unfold inbezitneming_5_4. simpl.
  destruct (eigendom st g) eqn:E; [contradiction| |]; rewrite andb_false_r; simpl; reflexivity.
Qed.

(** 5:4 is about movables only. *)
Theorem geen_occupatie_onroerend_5_4 : forall st p g gt,
  roerend g = false -> eigendom (inbezitneming_5_4 st p g gt) = eigendom st.
Proof. intros st p g gt Hr. unfold inbezitneming_5_4. simpl. rewrite Hr. reflexivity. Qed.

(** Other goods are unaffected. *)
Theorem inbezitneming_5_4_elders : forall st p g gt x,
  x <> g -> eigendom (inbezitneming_5_4 st p g gt) x = eigendom st x.
Proof.
  intros st p g gt x Hx. unfold inbezitneming_5_4. simpl.
  destruct (_ && _ && _); [apply zet_eig_neq; exact Hx|reflexivity].
Qed.

(** ** Art. 5:18 *)

(** The owner gives up possession (3:117 [Prijsgeven]); [oogmerk]: with the
    aim of getting rid of the ownership (input). *)
Definition prijsgeven_5_18 (st : Stand) (q : Persoon) (g : Goed) (oogmerk : bool) : Stand :=
  let s := bezitstand st in
  let s' := stapB s (Prijsgeven q g) in
  mkStand s'
    (if roerend g && oogmerk && is_alleen q (eigendom st g)
        && is_laatste persoon_eq_dec q (keten s g)
        && negb (is_laatste persoon_eq_dec q (keten s' g))
     then zet_eig (eigendom st) g Niemand else eigendom st).

Theorem prijsgeven_met_oogmerk_5_18 : forall st q g,
  roerend g = true -> eigendom st g = Alleen q -> keten (bezitstand st) g = [q] ->
  let st' := prijsgeven_5_18 st q g true in
  eigendom st' g = Niemand /\ keten (bezitstand st') g = [].
Proof.
  intros st q g Hr He Hk st'. subst st'. unfold prijsgeven_5_18, stapB. simpl.
  rewrite Hk. destruct (persoon_eq_dec q q); [|contradiction].
  rewrite keten_wijzig_eq. rewrite Hr, He. simpl.
  destruct (persoon_eq_dec q q); [|contradiction]. unfold is_laatste. simpl.
  destruct (persoon_eq_dec q q); [|contradiction]. simpl. split; [apply zet_eig_eq|reflexivity].
Qed.

(** Without that aim the owner loses possession (3:117) but keeps the
    ownership: the thing is lost, not ownerless. *)
Theorem prijsgeven_zonder_oogmerk_5_18 : forall st q g,
  eigendom (prijsgeven_5_18 st q g false) = eigendom st.
Proof. intros. unfold prijsgeven_5_18. simpl. rewrite andb_false_r. reflexivity. Qed.

(** Only the owner's abandonment ends ownership. *)
Theorem prijsgeven_door_niet_eigenaar_5_18 : forall st q g o,
  eigendom st g = Alleen o -> q <> o -> eigendom (prijsgeven_5_18 st q g true) = eigendom st.
Proof.
  intros st q g o He Hne. unfold prijsgeven_5_18. simpl. rewrite He. simpl.
  destruct (persoon_eq_dec o q); [congruence|]. rewrite !andb_false_r. reflexivity.
Qed.

(** 5:18 then 5:4: an abandoned movable becomes the property of whoever
    takes possession of it next. *)
Theorem prijsgeven_dan_occupatie : forall st q p g gt,
  roerend g = true -> eigendom st g = Alleen q -> keten (bezitstand st) g = [q] ->
  eigendom (inbezitneming_5_4 (prijsgeven_5_18 st q g true) p g gt) g = Alleen p.
Proof.
  intros st q p g gt Hr He Hk.
  destruct (prijsgeven_met_oogmerk_5_18 st q g Hr He Hk) as [H1 H2].
  apply occupatie_5_4; [exact Hr|exact H1|]. rewrite H2. intros [].
Qed.

(** ** Art. 5:19: animals.  All facts are inputs. *)
Record DierFeiten := mkDierFeiten {
  tam : bool;
  uit_macht : bool;                 (** lid 1: has left the owner's power *)
  verwilderd : bool;                (** lid 1 *)
  vrijheid_verkregen : bool;        (** lid 2 *)
  terstond_beproefd : bool;         (** lid 2: owner immediately tried to recapture *)
  pogingen_gestaakt : bool          (** lid 2 *)
}.

Definition dier_eigendom_verloren_5_19 (f : DierFeiten) : bool :=
  if tam f then uit_macht f && verwilderd f
  else vrijheid_verkregen f && (negb (terstond_beproefd f) || pogingen_gestaakt f).

Definition dier_5_19 (st : Stand) (g : Goed) (f : DierFeiten) : Stand :=
  mkStand (bezitstand st)
    (if dier_eigendom_verloren_5_19 f then zet_eig (eigendom st) g Niemand else eigendom st).

(** Lid 1: an escaped tame animal that has not become feral still belongs
    to its owner. *)
Theorem tam_dier_niet_verwilderd_5_19_lid1 : forall st g f,
  tam f = true -> verwilderd f = false -> eigendom (dier_5_19 st g f) = eigendom st.
Proof. intros st g f Ht Hv. unfold dier_5_19, dier_eigendom_verloren_5_19. simpl. rewrite Ht, Hv, andb_false_r. reflexivity. Qed.

(** Lid 2: a wild animal that escapes while the owner immediately and
    continuously tries to recapture it still belongs to him. *)
Theorem wild_dier_achtervolgd_5_19_lid2 : forall st g f,
  tam f = false -> terstond_beproefd f = true -> pogingen_gestaakt f = false ->
  eigendom (dier_5_19 st g f) = eigendom st.
Proof.
  intros st g f Ht Hb Hp. unfold dier_5_19, dier_eigendom_verloren_5_19. simpl.
  rewrite Ht, Hb, Hp. simpl. rewrite andb_false_r. reflexivity.
Qed.

(** Once ownership is lost under 5:19, 5:4 applies to whoever catches it. *)
Theorem dier_verloren_dan_occupatie : forall st g f p gt,
  roerend g = true -> dier_eigendom_verloren_5_19 f = true ->
  ~ In p (keten (bezitstand st) g) ->
  eigendom (inbezitneming_5_4 (dier_5_19 st g f) p g gt) g = Alleen p.
Proof.
  intros st g f p gt Hr Hv Hp. apply occupatie_5_4; [exact Hr| |exact Hp].
  unfold dier_5_19. simpl. rewrite Hv. apply zet_eig_eq.
Qed.

End Roerend.

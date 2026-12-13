(** * Cycle 8 (2026-12-13), GREEN: art. 1.2 lid 3 Wet IB 2001 gets a complete
      tie-break among several partner candidates.

    Proposed amendment (suggested wetswijziging, see
    docs/cycles/2026-12-13-partner-een-partner-rangorde.md):

      In artikel 1.2, derde lid, tweede volzin, wordt «geldt als partner
      degene die op grond van de in het eerste lid eerstgenoemde categorie
      als partner wordt aangemerkt» vervangen door: geldt als partner degene
      die als partner wordt aangemerkt op grond van het eerste onderdeel van
      het eerste lid op grond waarvan iemand als partner wordt aangemerkt;
      komen daarvoor meer personen in aanmerking, dan geldt de oudste van
      hen als partner; zijn zij even oud, dan geldt degene die de inspecteur
      onder hen aanwijst als partner.

    So: the 5a AWR partner still goes first (unchanged); otherwise the first
    onderdeel (a, b, ..., f) that holds for anyone decides; among several in
    that onderdeel the oldest; among several equally old the inspecteur
    designates one of them.  The age order and the designation are explicit
    inputs ([lft], [aanw]); the open-textured notions (whether an onderdeel
    holds for a person) are inputs of [Scenario] as in the Red file.

    Proved here: at most one partner comes out (first sentence of lid 3 is
    kept); only candidates come out; the QEX scenarios of the Red file get
    their answer; and wherever lid 3 as written already designated exactly
    one person, the amended rule designates the same one, and with at most
    one candidate it changes nothing.  Not proved (not claimed): that a
    partner comes out whenever there are candidates.  If the designation is
    missing or names someone outside the tied persons, the rule below
    designates nobody; the proposed text leaves that choice to the
    inspecteur, who is bound to designate. *)

From Stdlib Require Import List Bool Arith Lia.
Import ListNotations.
From NLLaw Require Import PartnerRangorde.

(** [lft p] is the age of [p] (larger = older): an input. *)
Definition Leeftijd := Kandidaat -> nat.

(** The aanwijzing by the inspecteur among equally old persons: an input. *)
Definition Aanwijzing := option Kandidaat.

(** The first onderdeel (a, b, ..., f) for which the persons of lid 1 are
    not empty, and those persons. *)
Definition niet_leeg {A : Type} (l : list A) : bool :=
  match l with [] => false | _ => true end.

Definition per_onderdeel (s : Scenario) : list (list Kandidaat) :=
  map (fun o => filter (fun p => voldoet s p o) (lid1_partners s)) onderdelen.

Definition eerste_onderdeel (s : Scenario) : list Kandidaat :=
  match find niet_leeg (per_onderdeel s) with Some l => l | None => [] end.

(** The oldest of a list (all that no one in the list is older than). *)
Definition oudsten (lft : Leeftijd) (l : list Kandidaat) : list Kandidaat :=
  filter (fun p => forallb (fun q => Nat.leb (lft q) (lft p)) l) l.

(** The amended tie-break: the first onderdeel that holds for anyone, the
    oldest among them, the aanwijzing among the equally old. *)
Definition kies_nieuw (lft : Leeftijd) (aanw : Aanwijzing) (s : Scenario)
  : list Kandidaat :=
  match oudsten lft (eerste_onderdeel s) with
  | [p] => [p]
  | (_ :: _ :: _) as gelijk =>
      match aanw with
      | Some a => if in_dec Nat.eq_dec a gelijk then [a] else []
      | None => []
      end
  | [] => []
  end.

(** Lid 3 amended: the frame of the Red file with the amended tie-break. *)
Definition gekozen_nieuw (s : Scenario) (lft : Leeftijd) (aanw : Aanwijzing)
  : list Kandidaat :=
  lid3_met (kies_nieuw lft aanw) s.

Lemma length_if {X Y : Prop} (d : {X} + {Y}) (v : list Kandidaat) :
  length v <= 1 -> length (if d then v else []) <= 1.
Proof. intro H. destruct d; cbn [length]; lia. Qed.

(** At most one partner: the first sentence of lid 3 holds under the
    amendment, for every scenario, age order and aanwijzing. *)
Theorem nieuw_hoogstens_een_partner : forall s lft aanw,
  length (gekozen_nieuw s lft aanw) <= 1.
Proof.
  intros s lft aanw. unfold gekozen_nieuw, lid3_met.
  destruct (totaal s) as [|a [|b t]]; simpl; try lia.
  destruct (awr_partner s); cbv iota; cbn [length]; try lia.
  unfold kies_nieuw.
  destruct (oudsten lft (eerste_onderdeel s)) as [|p [|p' r]]; cbv iota; cbn [length]; try lia.
  destruct aanw as [a'|]; cbv iota; cbn [length]; try lia.
  apply length_if; cbn [length]; lia.
Qed.

(** QEX 1 resolved: one by c, one by d, nobody in a: the one in the earlier
    onderdeel (c) is the partner, whatever the ages and the aanwijzing. *)
Theorem nieuw_qex_geen_a : forall lft aanw,
  gekozen_nieuw geval_geen_a lft aanw = [1].
Proof. intros lft aanw. unfold gekozen_nieuw, lid3_met, kies_nieuw. cbn. rewrite Nat.leb_refl. reflexivity. Qed.

(** QEX 2 resolved: two in onderdeel a: the older is the partner. *)
Theorem nieuw_qex_twee_a_oudste :
  gekozen_nieuw geval_twee_a (fun p => if Nat.eqb p 1 then 50 else 40) None = [1].
Proof. reflexivity. Qed.

(** Equally old: the aanwijzing decides, among the tied persons. *)
Theorem nieuw_qex_twee_a_gelijk_aangewezen :
  gekozen_nieuw geval_twee_a (fun _ => 40) (Some 2) = [2].
Proof. vm_compute. reflexivity. Qed.

(** Equally old and no aanwijzing (or one outside the tied persons): the
    rule designates nobody.  The text leaves the aanwijzing to the
    inspecteur; the model does not choose for him. *)
Theorem nieuw_qex_twee_a_gelijk_zonder_aanwijzing :
  gekozen_nieuw geval_twee_a (fun _ => 40) None = [].
Proof. reflexivity. Qed.

(** Unchanged: the 5a AWR partner still goes first. *)
Theorem nieuw_5a_gaat_voor : forall s lft aanw q,
  awr_partner s = Some q -> 2 <= length (totaal s) ->
  gekozen_nieuw s lft aanw = [q].
Proof. intros s lft aanw q H Hl. exact (lid3_met_5a _ s q H Hl). Qed.

(** Unchanged: with at most one candidate nothing differs. *)
Theorem nieuw_gelijk_bij_hoogstens_een_kandidaat : forall s lft aanw,
  length (totaal s) <= 1 -> gekozen_nieuw s lft aanw = gekozen s.
Proof.
  intros s lft aanw H. unfold gekozen_nieuw, gekozen.
  rewrite !lid3_met_hoogstens_een_kandidaat by exact H. reflexivity.
Qed.

(** Unchanged: wherever lid 3 as written designated exactly one person, the
    amended rule designates the same person. *)
Theorem nieuw_behoudt_enige_gekozene : forall s lft aanw p,
  gekozen s = [p] -> gekozen_nieuw s lft aanw = [p].
Proof.
  intros s lft aanw p H. unfold gekozen, lid3_met in H. unfold gekozen_nieuw, lid3_met, kies_nieuw.
  destruct (totaal s) as [|a [|b t]]; try exact H.
  destruct (awr_partner s); [exact H|].
  assert (Hev' : eerste_onderdeel s = [p]).
  { unfold eerste_onderdeel, per_onderdeel. cbn. unfold eerstgenoemd in H. rewrite H. reflexivity. }
  rewrite Hev'. unfold oudsten. cbn. rewrite Nat.leb_refl. reflexivity.
Qed.

(** Only candidates come out. *)
Theorem nieuw_kiest_kandidaat : forall s lft aanw p,
  In p (gekozen_nieuw s lft aanw) -> In p (totaal s).
Proof.
  intros s lft aanw p. unfold gekozen_nieuw, lid3_met.
  destruct (totaal s) as [|a [|b t]] eqn:Ht; [intro H; exact H|intro H; exact H|].
  destruct (awr_partner s) as [q|] eqn:Hq.
  - intros [<-|[]]. unfold totaal in Ht. rewrite Hq in Ht. rewrite <- Ht. left. reflexivity.
  - assert (Hsub : forall x, In x (eerste_onderdeel s) -> In x (totaal s)).
    { intros x Hx. unfold totaal. rewrite Hq.
      unfold eerste_onderdeel in Hx.
      destruct (find niet_leeg (per_onderdeel s)) as [l|] eqn:Hf; [|contradiction].
      apply find_some in Hf as [Hin _].
      unfold per_onderdeel in Hin. apply in_map_iff in Hin as [o [<- _]].
      apply filter_In in Hx as [Hx _]. exact Hx. }
    assert (Hold : forall x l, In x (oudsten lft l) -> In x l).
    { intros x l Hx. apply filter_In in Hx as [Hx _]. exact Hx. }
    unfold kies_nieuw.
    destruct (oudsten lft (eerste_onderdeel s)) as [|p0 [|p1 r]] eqn:Ho.
    + intro H; contradiction.
    + intros [<-|[]]. rewrite <- Ht. apply Hsub. apply Hold. rewrite Ho. left. reflexivity.
    + destruct aanw as [a'|]; [|intro H; contradiction].
      destruct (in_dec Nat.eq_dec a' (p0 :: p1 :: r)) as [Hi|Hn]; [|intro H; contradiction].
      intros [<-|[]]. rewrite <- Ht. apply Hsub. apply Hold. rewrite Ho. exact Hi.
Qed.

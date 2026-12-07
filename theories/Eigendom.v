(** * Eigendom in het algemeen: Burgerlijk Wetboek Boek 5, Titel 1
      (art. 5:1 - 5:3), with art. 5:17 (fruits under a genotsrecht).

    Source: the official consolidated XML of Burgerlijk Wetboek Boek 5
    (BWBR0005288), version 2024-01-01_0 (no end date in the manifest when
    retrieved on 7 December 2026):
    https://repository.officiele-overheidspublicaties.nl/bwb/BWBR0005288/2024-01-01_0/xml/BWBR0005288_2024-01-01_0.xml
    A copy and a plain-text extract of art. 5:1-5:31 are in sources/.

    Art. 5:1 lid 1: "Eigendom is het meest omvattende recht dat een persoon
      op een zaak kan hebben."  A qualitative statement; not formalised.
    Art. 5:1 lid 2: the owner may use the zaak to the exclusion of everyone,
      provided the use does not conflict with rights of others and respects
      restrictions based on statute and unwritten law.  Both limits are
      INPUTS ([strijdt_met_rechten_anderen], [beperking]).
    Art. 5:1 lid 3: the owner becomes owner of the separated fruits,
      "behoudens rechten van anderen" (input: [ander_vruchtgerechtigd]).
    Art. 5:2: the owner may claim the zaak from anyone who holds it without
      right.  Connected to the holding chain of [Bezit].
    Art. 5:3: "Voor zover de wet niet anders bepaalt, is de eigenaar van een
      zaak eigenaar van al haar bestanddelen."  Whether something is a
      bestanddeel (art. 3:4, verkeersopvatting) is an input ([deel_van]);
      so is "de wet bepaalt anders" ([wet_anders]). *)
From Stdlib Require Import List Bool ZArith Lia.
From NLLaw Require Import Bezit.
Import ListNotations.

(** Who owns a zaak: nobody, one person, or several co-owners, each with a
    weight (the value of his share; shares are weight / total). *)
Inductive Eigenaarschap (Persoon : Type) :=
  | Niemand
  | Alleen (p : Persoon)
  | Mede (aandelen : list (Persoon * Z)).
Arguments Niemand {Persoon}.
Arguments Alleen {Persoon}.
Arguments Mede {Persoon}.

Section Eigendom.

Context {Persoon Goed : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).
Context (goed_eq_dec : forall x y : Goed, {x = y} + {x <> y}).

(** p is (sole or co-) owner. *)
Definition is_gerechtigd (e : Eigenaarschap Persoon) (p : Persoon) : Prop :=
  e = Alleen p \/ exists a w, e = Mede a /\ In (p, w) a /\ (0 < w)%Z.

(** ** Art. 5:1 lid 2 *)
Section Gebruik.
Context {Gebruik : Type}.
Context (strijdt_met_rechten_anderen : Goed -> Gebruik -> Prop).
Context (beperking : Goed -> Gebruik -> Prop).   (** statute or unwritten law *)

(** The freedom of 5:1 lid 2, for a sole owner.  (Co-ownership is
    governed by art. 3:166 ff., not modelled.) *)
Definition vrij_gebruik_5_1 (eig : Goed -> Eigenaarschap Persoon)
  (p : Persoon) (g : Goed) (u : Gebruik) : Prop :=
  eig g = Alleen p /\ ~ strijdt_met_rechten_anderen g u /\ ~ beperking g u.

(** At most one person has this freedom (by construction: it requires sole
    ownership).  The owner's right to exclude others is not derived
    further; see 5:2 for the claim against a holder. *)
Theorem vrij_gebruik_uniek_5_1_lid2 : forall eig p q g u v,
  vrij_gebruik_5_1 eig p g u -> vrij_gebruik_5_1 eig q g v -> p = q.
Proof. intros eig p q g u v [H1 _] [H2 _]. congruence. Qed.

(** The freedom is limited: a conflicting right or a restriction excludes it,
    even for the owner. *)
Theorem gebruik_begrensd_5_1_lid2 : forall eig p g u,
  strijdt_met_rechten_anderen g u \/ beperking g u -> ~ vrij_gebruik_5_1 eig p g u.
Proof. intros eig p g u [H|H] [_ [H1 H2]]; contradiction. Qed.

End Gebruik.

(** ** Art. 5:1 lid 3 and 5:17: separated fruits *)

(** [ander]: a right of another to the fruits, e.g. a genotsrecht
    (art. 5:17: he acquires them by separation) or the possessor in good
    faith (art. 3:120 lid 1).  Which right that is, and which of several
    such rights prevails, is an input. *)
Definition eigenaar_vruchten_5_1_lid3 (eigenaar : Persoon) (ander : option Persoon) : Persoon :=
  match ander with Some q => q | None => eigenaar end.

Theorem vruchten_aan_eigenaar_5_1_lid3 : forall o,
  eigenaar_vruchten_5_1_lid3 o None = o.
Proof. reflexivity. Qed.

(** The 3:120 lid 1 right as a "recht van een ander" in the sense of 5:1
    lid 3: if somebody other than the owner possesses in good faith, he
    gets the separated fruits; otherwise the owner does.  A genotsrecht
    ([genot], 5:17) is given priority here (interpretive choice). *)
Definition ander_vruchtgerechtigd (s : @Toestand Persoon Goed) (o : Persoon) (g : Goed)
  (genot : option Persoon) : option Persoon :=
  match genot with
  | Some q => Some q
  | None =>
      match laatste (keten s g) with
      | Some b => if persoon_eq_dec b o then None
                  else if goede_trouw s g then Some b else None
      | None => None
      end
  end.

Theorem vruchten_bezitter_te_goeder_trouw_3_120_5_1 : forall s o b g,
  bezit s b g -> b <> o -> goede_trouw s g = true ->
  eigenaar_vruchten_5_1_lid3 o (ander_vruchtgerechtigd s o g None) = b.
Proof.
  intros s o b g Hb Hne Hgt. unfold bezit in Hb. simpl. rewrite Hb.
  destruct (persoon_eq_dec b o); [contradiction|]. rewrite Hgt. reflexivity.
Qed.

Theorem vruchten_kwade_trouw_eigenaar_5_1_lid3 : forall s o b g,
  bezit s b g -> goede_trouw s g = false ->
  eigenaar_vruchten_5_1_lid3 o (ander_vruchtgerechtigd s o g None) = o.
Proof.
  intros s o b g Hb Hgt. unfold bezit in Hb. simpl. rewrite Hb.
  destruct (persoon_eq_dec b o); [reflexivity|]. rewrite Hgt. reflexivity.
Qed.

Theorem vruchten_genotsrecht_5_17 : forall s o g q,
  eigenaar_vruchten_5_1_lid3 o (ander_vruchtgerechtigd s o g (Some q)) = q.
Proof. reflexivity. Qed.

(** ** Art. 5:2: revindicatie *)

(** [recht_tot_houden q g]: q has a right to hold g against the owner
    (e.g. lease, pledge, retention); an input.  "zonder recht houdt" is
    holding (as bezitter or houder, art. 3:107) without such a right.
    The owner himself is never the defendant. *)
Definition bevoegd_op_te_eisen_5_2 (eig : Goed -> Eigenaarschap Persoon)
  (recht_tot_houden : Persoon -> Goed -> Prop)
  (s : @Toestand Persoon Goed) (o q : Persoon) (g : Goed) : Prop :=
  eig g = Alleen o /\ houdt s q g /\ q <> o /\ ~ recht_tot_houden q g.

(** "van een ieder": against a houder as well as against the bezitter. *)
Theorem opeisen_ook_van_houder_5_2 : forall eig R s o q g,
  eig g = Alleen o -> houder s q g -> q <> o -> ~ R q g ->
  bevoegd_op_te_eisen_5_2 eig R s o q g.
Proof. intros eig R s o q g He [Hh _] Hne HR. repeat split; assumption. Qed.

(** An owner who no longer holds his zaak while somebody does, always has a
    bezitter to claim from (who is not the owner himself); whether that
    bezitter has a right to hold is the only remaining question. *)
Theorem eigenaar_vindt_wederpartij_5_2 : forall eig R s o q g,
  eig g = Alleen o -> ~ houdt s o g -> houdt s q g ->
  exists b, bezit s b g /\ b <> o /\ (~ R b g -> bevoegd_op_te_eisen_5_2 eig R s o b g).
Proof.
  intros eig R s o q g He Ho Hq.
  destruct (houdt_impliceert_bezitter s q g Hq) as [b Hb].
  assert (Hbh : houdt s b g) by (apply laatste_In; exact Hb).
  assert (Hbo : b <> o) by (intros ->; contradiction).
  exists b. split; [exact Hb|]. split; [exact Hbo|].
  intros HR. repeat split; assumption.
Qed.

Theorem geen_opeising_bij_recht_5_2 : forall eig R s o q g,
  R q g -> ~ bevoegd_op_te_eisen_5_2 eig R s o q g.
Proof. intros eig R s o q g HR [_ [_ [_ H]]]. contradiction. Qed.

(** Only the owner: a former owner (e.g. after natrekking, 5:14) cannot. *)
Theorem alleen_eigenaar_eist_op_5_2 : forall eig R s o q g,
  eig g <> Alleen o -> ~ bevoegd_op_te_eisen_5_2 eig R s o q g.
Proof. intros eig R s o q g Hn [H _]. contradiction. Qed.

(** ** Art. 5:3: bestanddelen *)

Section Bestanddelen.

(** [deel_van d = Some h]: d is a bestanddeel of h (art. 3:4, an input).
    [wet_anders d = true]: the law provides otherwise for d (e.g. art. 5:20
    lid 2 for cables and pipes).  [eig0] is the ownership of things in
    their own right (wholes, and parts for which the law provides
    otherwise). *)
Context (deel_van : Goed -> option Goed).
Context (wet_anders : Goed -> bool).
Context (eig0 : Goed -> Eigenaarschap Persoon).

(** Ownership after applying 5:3: follow the bestanddeel relation upward,
    at most [n] steps, unless the law provides otherwise. *)
Fixpoint eig_5_3 (n : nat) (x : Goed) : Eigenaarschap Persoon :=
  match n with
  | O => eig0 x
  | S n' =>
      match deel_van x with
      | Some h => if wet_anders x then eig0 x else eig_5_3 n' h
      | None => eig0 x
      end
  end.

(** The upward path from x has length < n (no cycle within n steps). *)
Fixpoint top_binnen (n : nat) (x : Goed) : Prop :=
  match n with
  | O => False
  | S n' => match deel_van x with Some h => top_binnen n' h | None => True end
  end.

Lemma eig_5_3_stabiel : forall n m x, top_binnen n x -> n <= m -> eig_5_3 m x = eig_5_3 n x.
Proof.
  induction n as [|n IH]; intros m x Ht Hle; [destruct Ht|].
  destruct m as [|m]; [lia|]. simpl in *.
  destruct (deel_van x) as [h|]; [|reflexivity].
  destruct (wet_anders x); [reflexivity|]. apply IH; [exact Ht|lia].
Qed.

(** Art. 5:3: with enough steps, a bestanddeel has the same owner as the
    thing it is part of, unless the law provides otherwise. *)
Theorem bestanddeel_volgt_5_3 : forall n d h,
  deel_van d = Some h -> wet_anders d = false -> top_binnen n h ->
  eig_5_3 (S n) d = eig_5_3 n h.
Proof. intros n d h Hd Hw Ht. simpl. rewrite Hd, Hw. reflexivity. Qed.

(** Transitively: a part of a part follows the whole. *)
Theorem bestanddeel_transitief_5_3 : forall n d m h,
  deel_van d = Some m -> wet_anders d = false ->
  deel_van m = Some h -> wet_anders m = false -> top_binnen n h ->
  eig_5_3 (S (S n)) d = eig_5_3 n h.
Proof. intros n d m h Hd Hw Hm Hw' Ht. simpl. rewrite Hd, Hw, Hm, Hw'. reflexivity. Qed.

(** Where the law provides otherwise, the part keeps its own owner. *)
Theorem wet_anders_5_3 : forall n d,
  wet_anders d = true -> eig_5_3 n d = eig0 d.
Proof. intros [|n] d Hw; simpl; [reflexivity|]. destruct (deel_van d); [rewrite Hw|]; reflexivity. Qed.

End Bestanddelen.

(** ** Natrekking as a change of the bestanddeel relation.

    Making d a bestanddeel of h changes nothing in [eig0]: the new owner
    of d follows from 5:3.  If the upward path from h does not pass d
    (no cycle), h's own ownership is unaffected. *)
Definition maak_deel (deel_van : Goed -> option Goed) (d h : Goed) : Goed -> option Goed :=
  fun x => if goed_eq_dec x d then Some h else deel_van x.

(** The upward path from x within n steps avoids d. *)
Fixpoint mijdt (deel_van : Goed -> option Goed) (d : Goed) (n : nat) (x : Goed) : Prop :=
  x <> d /\ match n with
            | O => True
            | S n' => match deel_van x with Some h => mijdt deel_van d n' h | None => True end
            end.

Lemma eig_5_3_maak_deel_elders : forall deel_van wa eig0 d h n x,
  mijdt deel_van d n x ->
  eig_5_3 (maak_deel deel_van d h) wa eig0 n x = eig_5_3 deel_van wa eig0 n x.
Proof.
  intros dv wa e0 d h. induction n as [|n IH]; intros x [Hx Hrest]; [reflexivity|].
  simpl. unfold maak_deel at 1. destruct (goed_eq_dec x d); [contradiction|].
  destruct (dv x) as [y|]; [|reflexivity].
  destruct (wa x); [reflexivity|]. apply IH. exact Hrest.
Qed.

Lemma top_binnen_maak_deel : forall deel_van d h n x,
  mijdt deel_van d n x -> top_binnen deel_van n x ->
  top_binnen (maak_deel deel_van d h) n x.
Proof.
  intros dv d h. induction n as [|n IH]; intros x [Hx Hrest] Ht; [destruct Ht|].
  simpl in *. unfold maak_deel at 1. destruct (goed_eq_dec x d); [contradiction|].
  destruct (dv x); [apply IH; assumption|exact I].
Qed.

(** Art. 5:3 + 5:14 lid 1 in one statement: after d becomes a bestanddeel
    of h (and the law does not provide otherwise for d), d belongs to
    whoever owns h, and h's own owner does not change. *)
Theorem natrekking_via_5_3 : forall deel_van wa eig0 d h n,
  wa d = false -> mijdt deel_van d n h -> top_binnen deel_van n h ->
  let dv' := maak_deel deel_van d h in
  eig_5_3 dv' wa eig0 (S n) d = eig_5_3 deel_van wa eig0 n h
  /\ eig_5_3 dv' wa eig0 n h = eig_5_3 deel_van wa eig0 n h.
Proof.
  intros dv wa e0 d h n Hw Hm Ht dv'. subst dv'. split.
  - simpl. unfold maak_deel at 1. destruct (goed_eq_dec d d); [|contradiction].
    rewrite Hw. apply eig_5_3_maak_deel_elders. exact Hm.
  - apply eig_5_3_maak_deel_elders. exact Hm.
Qed.

End Eigendom.

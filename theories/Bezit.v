(** * Bezit en houderschap: Burgerlijk Wetboek Boek 3, Titel 5,
      art. 3:107 - 3:118 (state model).

    Source: the official consolidated XML of the Burgerlijk Wetboek Boek 3
    (BWBR0005291), version 2025-07-01_0, retrieved on 7 December 2026:
    https://repository.officiele-overheidspublicaties.nl/bwb/BWBR0005291/2025-07-01_0/xml/BWBR0005291_2025-07-01_0.xml
    (human-readable: https://wetten.overheid.nl/BWBR0005291/2025-07-01 ).
    A copy of the XML and a plain-text extract of art. 3:107-3:125 are in
    sources/.

    ** What is modelled

    For every good there is one *holding chain* [keten s g]:

        [h1; h2; ...; hn]

    meaning: h1 has the factual power over g, h1 holds g for h2, h2 holds it
    for h3, ..., and hn holds it for himself.  So hn is the bezitter
    (art. 3:107 lid 1), h1..h(n-1) are houders, and possession is
    onmiddellijk when n = 1, middellijk otherwise (art. 3:107 lid 2-4).
    An empty chain means nobody holds the good.

    Events ([Gebeurtenis]) are the legal facts of art. 3:110-3:117; [stap]
    gives their effect.  The state also carries one bit per good, whether
    the current possession is te goeder trouw; art. 3:116 and art. 3:118
    lid 2 say how that bit travels.

    ** What is NOT decided here (open texture)

    - Art. 3:108: whether someone holds a good, and for whom, is judged by
      the verkeersopvatting on outward facts.  The model does not decide
      this.  The *qualification* of real-world facts into events is an
      input: see [naar_verkeersopvatting], which takes the qualification
      function as an argument.
    - Art. 3:118 lid 1: whether a new possessor is te goeder trouw is an
      input ([gt] fields on the events), not computed.  For a tegenspraak
      (art. 3:111) the input is narrower: [titel], whether the former
      houder relies on a title on which he may reasonably consider himself
      rightholder; without it he is recorded not te goeder trouw
      ([tegenspraak_zonder_titel_kwade_trouw]).

    ** Simplifications

    - One chain per good: medebezit (joint possession) and possession of
      a share are not modelled.
    - Abandonment ([Prijsgeven], art. 3:117 lid 1) is modelled only for
      onmiddellijk bezit.
    - Art. 3:114 is modelled for the onmiddellijk bezitter; transfer of
      middellijk bezit goes through art. 3:115 onder c ([LongaManu]).
    - The three 3:115 forms apply only to zaken (the article says "de
      zaak"); see [soort].
    - Art. 3:110 ([VerkrijgingVoor]) makes the principal q the bezitter.
      If q already possesses, the event only has effect when q holds the
      good himself ([q] is the whole chain); existing holders are never
      dropped.  If q did not hold the good, the old chain ends: q acquires
      possession and the old bezitter loses it (art. 3:117 lid 1), stated in
      [verkrijging_voor_nieuwe_bezitter_3_110].
    - The legal *title* of a houder (art. 3:111 "onder dezelfde titel") is
      not modelled, only for whom he holds. *)
From Stdlib Require Import List Bool PeanoNat.
Import ListNotations.

(** ** Kinds of goods (art. 3:1: goederen zijn alle zaken en alle
    vermogensrechten). *)
Inductive Soort := Zaak | Vermogensrecht.

Section Bezit.

Context {Persoon Goed : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).
Context (goed_eq_dec : forall x y : Goed, {x = y} + {x <> y}).
Context (soort : Goed -> Soort).

(** ** The state *)
Record Toestand := mkToestand {
  keten : Goed -> list Persoon;      (** holding chain, see header *)
  goede_trouw : Goed -> bool         (** current possession te goeder trouw? *)
}.

Fixpoint laatste (l : list Persoon) : option Persoon :=
  match l with
  | [] => None
  | [x] => Some x
  | _ :: t => laatste t
  end.

(** *** Art. 3:107 *)

(** "Houden": p appears in the holding chain of g. *)
Definition houdt (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  In p (keten s g).

(** Art. 3:107 lid 1: bezit is het houden van een goed voor zichzelf. *)
Definition bezit (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  laatste (keten s g) = Some p.

(** Houderschap: holding, but not for oneself (i.e. for another). *)
Definition houder (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  houdt s p g /\ laatste (keten s g) <> Some p.

(** [houdt_voor s h p g]: h holds g directly for p (h is just below p in
    the chain). *)
Definition houdt_voor (s : Toestand) (h p : Persoon) (g : Goed) : Prop :=
  exists l1 l2, keten s g = l1 ++ h :: p :: l2.

(** Art. 3:107 lid 2: onmiddellijk bezit: bezit "zonder dat een ander het
    goed voor hem houdt". *)
Definition onmiddellijk_bezit (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  bezit s p g /\ ~ (exists h, h <> p /\ houdt_voor s h p g).

(** Art. 3:107 lid 3: middellijk bezit: "door middel van een ander die het
    goed voor hem houdt". *)
Definition middellijk_bezit (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  bezit s p g /\ exists h, h <> p /\ houdt_voor s h p g.

(** Art. 3:107 lid 4: houderschap is op overeenkomstige wijze onmiddellijk
    of middellijk. *)
Definition onmiddellijk_houder (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  houder s p g /\ hd_error (keten s g) = Some p.
Definition middellijk_houder (s : Toestand) (p : Persoon) (g : Goed) : Prop :=
  houder s p g /\ exists h, h <> p /\ houdt_voor s h p g.

(** Well-formedness: nobody appears twice in a chain. *)
Definition wf (s : Toestand) : Prop := forall g, NoDup (keten s g).

(** ** Events (art. 3:110 - 3:117) *)
Inductive Gebeurtenis :=
  (** Art. 3:113 lid 1: p takes factual power over g ([gt]: 3:118 lid 1
      outcome, an input). *)
  | Inbezitneming (p : Persoon) (g : Goed) (gt : bool)
  (** Art. 3:113 lid 2: an isolated exercise of power over a good possessed
      by someone else. *)
  | LosseMachtsuitoefening (p : Persoon) (g : Goed)
  (** Art. 3:111: a merely internal change of mind of p. *)
  | Wilsverandering (p : Persoon) (g : Goed)
  (** Art. 3:110: h acquires g under a legal relationship whose purport is
      that h holds what he acquires for q. *)
  | VerkrijgingVoor (h q : Persoon) (g : Goed) (gt : bool)
  (** Art. 3:114: bezitter q enables r to exercise the power q had. *)
  | FeitelijkeOverdracht (q r : Persoon) (g : Goed) (gt : bool)
  (** Art. 3:115 onder a (constitutum possessorium): vervreemder q keeps
      the zaak and henceforth holds it for verkrijger r. *)
  | Constitutum (q r : Persoon) (g : Goed) (gt : bool)
  (** Art. 3:115 onder b (traditio brevi manu): verkrijger r already held
      the zaak for vervreemder q. *)
  | BreviManu (q r : Persoon) (g : Goed) (gt : bool)
  (** Art. 3:115 onder c (longa manu): a third person held the zaak for q
      and after the transfer holds it for r; [erkend] = the third has
      acknowledged the transfer or it was notified to him. *)
  | LongaManu (q r : Persoon) (g : Goed) (erkend : bool) (gt : bool)
  (** The direct holder h returns g to q, for whom he held it. *)
  | Teruggave (h q : Persoon) (g : Goed)
  (** Art. 3:111: a tegenspraak by houder p of the right of q, a person
      for whom p holds (directly or through others, so also the bezitter).
      [kenbaar]: the tegenspraak is outwardly clear to q ("zolang niet
      blijkt"); without it nothing changes.  [titel]: p relies on a title on
      which he may reasonably consider himself rightholder (art. 3:118
      lid 1, an input); this is the only way the new possession can be
      recorded te goeder trouw. *)
  | Tegenspraak (p q : Persoon) (g : Goed) (kenbaar titel : bool)
  (** Art. 3:117 lid 1: bezitter q manifestly abandons g. *)
  | Prijsgeven (q : Persoon) (g : Goed)
  (** Art. 3:116: n succeeds o under a general title (e.g. inheritance),
      for all goods at once. *)
  | Opvolging (o n : Persoon).

(** ** Effect of events *)

Definition inb (p : Persoon) (c : list Persoon) : bool :=
  if in_dec persoon_eq_dec p c then true else false.

Definition is_laatste (p : Persoon) (c : list Persoon) : bool :=
  match laatste c with
  | Some x => if persoon_eq_dec x p then true else false
  | None => false
  end.

Definition zelfde (a b : option Persoon) : bool :=
  match a, b with
  | Some x, Some y => if persoon_eq_dec x y then true else false
  | None, None => true
  | _, _ => false
  end.

(** [c] is exactly [[p]]: p holds the good himself and nobody else holds. *)
Definition is_enkel (p : Persoon) (c : list Persoon) : bool :=
  match c with
  | [x] => if persoon_eq_dec x p then true else false
  | _ => false
  end.

Definition is_zaak (g : Goed) : bool :=
  match soort g with Zaak => true | Vermogensrecht => false end.

(** Prefix of [c] up to and including the first occurrence of [p]. *)
Fixpoint tot_en_met (p : Persoon) (c : list Persoon) : list Persoon :=
  match c with
  | [] => []
  | x :: t => if persoon_eq_dec x p then [x] else x :: tot_en_met p t
  end.

(** Suffix of [c] after the first occurrence of [p]: the persons for whom
    p holds (directly or through others). *)
Fixpoint na_persoon (p : Persoon) (c : list Persoon) : list Persoon :=
  match c with
  | [] => []
  | x :: t => if persoon_eq_dec x p then t else na_persoon p t
  end.

(** Replace the chain of [g] by [c].  The good-faith bit is kept when the
    bezitter does not change (art. 3:118 lid 2: once te goeder trouw, a
    bezitter is deemed to remain so), and is otherwise [gt], the
    assessment of the new possession. *)
Definition wijzig (s : Toestand) (g : Goed) (c : list Persoon) (gt : bool)
  : Toestand :=
  mkToestand
    (fun x => if goed_eq_dec x g then c else keten s x)
    (fun x => if goed_eq_dec x g
              then (if zelfde (laatste (keten s g)) (laatste c)
                    then goede_trouw s g else gt)
              else goede_trouw s x).

(** Art. 3:116: the successor n takes o's place in every chain.  If n
    already occurs in the chain, the part between n and o's old place is a
    loop (n would hold for someone who holds for n) and collapses: the
    result is the part before the first of n/o, then n, then the part after
    the last of n/o.  So the person with the factual power keeps it.
    [treft o n x]: x is o or n. *)
Definition treft (o n x : Persoon) : bool :=
  if persoon_eq_dec x o then true else if persoon_eq_dec x n then true else false.

(** Suffix after the last element that is o or n (or the whole list if
    there is none). *)
Fixpoint na_treffer (o n : Persoon) (t : list Persoon) : list Persoon :=
  match t with
  | [] => []
  | y :: t' => if existsb (treft o n) t' then na_treffer o n t'
               else if treft o n y then t' else t
  end.

Fixpoint opvolg (o n : Persoon) (c : list Persoon) : list Persoon :=
  match c with
  | [] => []
  | x :: t => if treft o n x then n :: na_treffer o n t else x :: opvolg o n t
  end.

Definition stap (s : Toestand) (e : Gebeurtenis) : Toestand :=
  match e with
  | Inbezitneming p g gt =>
      (* 3:111: a houder cannot change his title by taking power himself.
         A bezitter who takes the good back from his houder becomes
         onmiddellijk bezitter (3:107 lid 2); his good-faith bit stays.
         Anyone outside the chain: 3:113 lid 1. *)
      if inb p (keten s g) && negb (is_laatste p (keten s g)) then s
      else wijzig s g [p] gt
  | LosseMachtsuitoefening _ _ => s
  | Wilsverandering _ _ => s
  | VerkrijgingVoor h q g gt =>
      if persoon_eq_dec h q then s
      else if negb (inb q (keten s g)) || is_enkel q (keten s g)
           then wijzig s g [h; q] gt else s
  | FeitelijkeOverdracht q r g gt =>
      match keten s g with
      | [x] => if persoon_eq_dec x q
               then (if persoon_eq_dec r q then s else wijzig s g [r] gt)
               else s
      | _ => s
      end
  | Constitutum q r g gt =>
      if is_zaak g && is_laatste q (keten s g) && negb (inb r (keten s g))
      then wijzig s g (keten s g ++ [r]) gt else s
  | BreviManu q r g gt =>
      if is_zaak g && is_laatste q (keten s g) && inb r (keten s g)
         && negb (is_laatste r (keten s g))
      then wijzig s g (tot_en_met r (keten s g)) gt else s
  | LongaManu q r g erkend gt =>
      if erkend && is_zaak g && is_laatste q (keten s g)
         && Nat.leb 2 (length (keten s g)) && negb (inb r (keten s g))
      then wijzig s g (removelast (keten s g) ++ [r]) gt else s
  | Teruggave h q g =>
      match keten s g with
      | h' :: q' :: rest =>
          if persoon_eq_dec h' h then
            if persoon_eq_dec q' q then wijzig s g (q :: rest) (goede_trouw s g) else s
          else s
      | _ => s
      end
  | Tegenspraak p q g kenbaar titel =>
      if kenbaar && inb p (keten s g) && negb (is_laatste p (keten s g))
         && inb q (na_persoon p (keten s g))
      then wijzig s g (tot_en_met p (keten s g)) titel else s
  | Prijsgeven q g =>
      match keten s g with
      | [x] => if persoon_eq_dec x q then wijzig s g [] false else s
      | _ => s
      end
  | Opvolging o n =>
      mkToestand (fun g => opvolg o n (keten s g)) (goede_trouw s)
  end.

Definition verloop (s : Toestand) (es : list Gebeurtenis) : Toestand :=
  fold_left stap es s.

(** Art. 3:108: real-world facts are first qualified by the
    verkeersopvatting (an input function [vo]), then given effect. *)
Definition naar_verkeersopvatting {Feit : Type}
  (vo : Feit -> Gebeurtenis) (s : Toestand) (fs : list Feit) : Toestand :=
  verloop s (map vo fs).

(** ** Helper lemmas on lists *)

Lemma laatste_app_single : forall l x, laatste (l ++ [x]) = Some x.
Proof.
  induction l as [|a l IH]; intros x; [reflexivity|].
  simpl. rewrite IH. destruct l; reflexivity.
Qed.

Lemma laatste_Some : forall l p, laatste l = Some p -> exists l', l = l' ++ [p].
Proof.
  induction l as [|a l IH]; intros p H; [discriminate|].
  destruct l as [|b l].
  - simpl in H. injection H as ->. exists []. reflexivity.
  - change (laatste (b :: l) = Some p) in H.
    destruct (IH p H) as [l' E]. exists (a :: l'). rewrite E. reflexivity.
Qed.

Lemma laatste_In : forall l p, laatste l = Some p -> In p l.
Proof.
  intros l p H. destruct (laatste_Some l p H) as [l' ->].
  apply in_or_app. right. left. reflexivity.
Qed.

Lemma laatste_None : forall l, laatste l = None -> l = [].
Proof.
  induction l as [|a l IH]; intros H; [reflexivity|].
  destruct l; [discriminate|]. specialize (IH H). discriminate.
Qed.

Lemma laatste_cons_cons : forall x y l, laatste (x :: y :: l) = laatste (y :: l).
Proof. reflexivity. Qed.

Lemma tot_en_met_prefix : forall p c, exists suf, c = tot_en_met p c ++ suf.
Proof.
  intros p. induction c as [|x t IH]; [exists []; reflexivity|].
  simpl. destruct (persoon_eq_dec x p).
  - exists t. reflexivity.
  - destruct IH as [suf E]. exists suf. simpl. rewrite <- E. reflexivity.
Qed.

Lemma tot_en_met_laatste : forall p c, In p c -> laatste (tot_en_met p c) = Some p.
Proof.
  intros p. induction c as [|x t IH]; intros H; [destruct H|].
  simpl. destruct (persoon_eq_dec x p) as [->|Hne]; [reflexivity|].
  destruct H as [->|H]; [congruence|].
  specialize (IH H). destruct (tot_en_met p t) as [|y l]; [discriminate|].
  exact IH.
Qed.

Lemma NoDup_app_l : forall (l1 l2 : list Persoon), NoDup (l1 ++ l2) -> NoDup l1.
Proof.
  induction l1 as [|a l1 IH]; intros l2 H; [constructor|].
  inversion H as [|? ? Hn Hd]; subst. constructor; [|eapply IH; eauto].
  intros Hin. apply Hn. apply in_or_app. left. exact Hin.
Qed.

Lemma NoDup_snoc : forall (l : list Persoon) r, NoDup l -> ~ In r l -> NoDup (l ++ [r]).
Proof.
  induction l as [|a l IH]; intros r Hd Hr; simpl.
  - constructor; [intros []|constructor].
  - inversion Hd; subst. constructor.
    + intros Hin. apply in_app_or in Hin as [Hin|[<-|[]]]; [contradiction|].
      apply Hr. left. reflexivity.
    + apply IH; [assumption|]. intros Hin. apply Hr. right. exact Hin.
Qed.

Lemma In_removelast : forall (l : list Persoon) x, In x (removelast l) -> In x l.
Proof.
  intros l x H. destruct l as [|a l]; [destruct H|].
  rewrite (app_removelast_last a (l := a :: l)) by discriminate.
  apply in_or_app. left. exact H.
Qed.

Lemma NoDup_removelast : forall (l : list Persoon), NoDup l -> NoDup (removelast l).
Proof.
  intros l H. destruct l as [|a l]; [constructor|].
  rewrite (app_removelast_last a (l := a :: l)) in H by discriminate.
  eapply NoDup_app_l. exact H.
Qed.

Lemma inb_true : forall p c, inb p c = true <-> In p c.
Proof.
  intros p c. unfold inb. destruct (in_dec persoon_eq_dec p c); split; intros; congruence || contradiction || reflexivity.
Qed.

Lemma is_laatste_true : forall p c, is_laatste p c = true <-> laatste c = Some p.
Proof.
  intros p c. unfold is_laatste. destruct (laatste c) as [x|];
    [destruct (persoon_eq_dec x p)|]; split; intros; congruence.
Qed.

Lemma zelfde_refl : forall a, zelfde a a = true.
Proof.
  intros [x|]; simpl; [destruct (persoon_eq_dec x x)|]; congruence.
Qed.

Lemma NoDup_app_disj : forall (l1 l2 : list Persoon) x,
  NoDup (l1 ++ l2) -> In x l1 -> In x l2 -> False.
Proof.
  induction l1 as [|a l1 IH]; intros l2 x Hd H1 H2; [destruct H1|].
  inversion Hd as [|? ? Hn Hd']; subst. destruct H1 as [->|H1].
  - apply Hn. apply in_or_app. right. exact H2.
  - eapply IH; eassumption.
Qed.

Lemma laatste_app_ne : forall l1 l2, l2 <> [] -> laatste (l1 ++ l2) = laatste l2.
Proof.
  intros l1 l2 H. destruct l2 as [|x l2] using rev_ind; [congruence|].
  rewrite app_assoc, !laatste_app_single. reflexivity.
Qed.

Lemma zelfde_true : forall a b, zelfde a b = true -> a = b.
Proof.
  intros [x|] [y|]; simpl; try discriminate; try reflexivity.
  destruct (persoon_eq_dec x y); congruence.
Qed.

Lemma is_enkel_true : forall p c, is_enkel p c = true <-> c = [p].
Proof.
  intros p [|x [|y l]]; simpl; try (split; intros; discriminate).
  destruct (persoon_eq_dec x p); split; intros; congruence.
Qed.

Lemma laatste_cons_ne : forall x l, l <> [] -> laatste (x :: l) = laatste l.
Proof. intros x [|y l] H; [congruence|reflexivity]. Qed.

Lemma NoDup_app_r : forall (l1 l2 : list Persoon), NoDup (l1 ++ l2) -> NoDup l2.
Proof.
  induction l1 as [|a l1 IH]; intros l2 H; [exact H|].
  inversion H; subst. apply IH. assumption.
Qed.

Lemma tot_en_met_na_persoon : forall p c, c = tot_en_met p c ++ na_persoon p c.
Proof.
  intros p. induction c as [|x t IH]; [reflexivity|].
  simpl. destruct (persoon_eq_dec x p); [reflexivity|]. simpl. rewrite <- IH. reflexivity.
Qed.

(** *** Lemmas on [opvolg] *)

Lemma treft_false : forall o n y, treft o n y = false <-> y <> o /\ y <> n.
Proof.
  intros o n y. unfold treft.
  destruct (persoon_eq_dec y o), (persoon_eq_dec y n); split; intros H;
    try discriminate; try (destruct H; contradiction); auto.
Qed.

Lemma treft_n : forall o n, treft o n n = true.
Proof.
  intros o n. unfold treft. destruct (persoon_eq_dec n o); [reflexivity|].
  destruct (persoon_eq_dec n n); congruence.
Qed.

Lemma treft_o : forall o n, treft o n o = true.
Proof. intros o n. unfold treft. destruct (persoon_eq_dec o o); congruence. Qed.

Lemma existsb_false_iff : forall (f : Persoon -> bool) l,
  existsb f l = false <-> forall x, In x l -> f x = false.
Proof.
  intros f l. induction l as [|a l IH]; simpl.
  - split; [intros _ x []|reflexivity].
  - rewrite orb_false_iff, IH. split.
    + intros [Ha Hl] x [<-|Hx]; auto.
    + intros H. split; auto.
Qed.

Lemma na_treffer_suffix : forall o n t, exists pre, t = pre ++ na_treffer o n t.
Proof.
  intros o n. induction t as [|y t IH]; [exists []; reflexivity|].
  cbn [na_treffer]. destruct (existsb (treft o n) t).
  - destruct IH as [pre E]. exists (y :: pre). simpl. rewrite <- E. reflexivity.
  - destruct (treft o n y); [exists [y]|exists []]; reflexivity.
Qed.

Lemma na_treffer_vrij : forall o n t y, In y (na_treffer o n t) -> treft o n y = false.
Proof.
  intros o n. induction t as [|z t IH]; intros y H; [destruct H|].
  cbn [na_treffer] in H. destruct (existsb (treft o n) t) eqn:E.
  - apply IH. exact H.
  - pose proof (proj1 (existsb_false_iff (treft o n) t) E) as E'. clear E. rename E' into E.
    destruct (treft o n z) eqn:Z.
    + apply E. exact H.
    + destruct H as [<-|H]; [exact Z|apply E; exact H].
Qed.

Lemma na_treffer_leeg : forall o n t, t <> [] -> na_treffer o n t = [] ->
  exists z, laatste t = Some z /\ treft o n z = true.
Proof.
  intros o n. induction t as [|y t IH]; intros Hne H; [congruence|].
  cbn [na_treffer] in H. destruct (existsb (treft o n) t) eqn:E.
  - assert (Ht : t <> []) by (intros ->; discriminate).
    destruct (IH Ht H) as [z [L Z]]. exists z. split; [|exact Z].
    rewrite laatste_cons_ne by exact Ht. exact L.
  - destruct (treft o n y) eqn:Z.
    + subst t. exists y. split; [reflexivity|exact Z].
    + discriminate.
Qed.

Lemma opvolg_treft : forall o n x t, treft o n x = true ->
  opvolg o n (x :: t) = n :: na_treffer o n t.
Proof. intros o n x t H. cbn [opvolg]. rewrite H. reflexivity. Qed.

Lemma opvolg_vrij : forall o n x t, treft o n x = false ->
  opvolg o n (x :: t) = x :: opvolg o n t.
Proof. intros o n x t H. cbn [opvolg]. rewrite H. reflexivity. Qed.

Lemma opvolg_ne : forall o n c, c <> [] -> opvolg o n c <> [].
Proof.
  intros o n [|x t] H; [congruence|].
  destruct (treft o n x) eqn:X; [rewrite opvolg_treft|rewrite opvolg_vrij]; easy.
Qed.

(** The last element (the bezitter) is renamed exactly as by "replace o
    by n". *)
Lemma laatste_opvolg : forall o n c,
  laatste (opvolg o n c) =
  option_map (fun x => if persoon_eq_dec x o then n else x) (laatste c).
Proof.
  intros o n.
  assert (Hf : forall z, treft o n z = true -> (if persoon_eq_dec z o then n else z) = n).
  { intros z Z. destruct (persoon_eq_dec z o); [reflexivity|].
    unfold treft in Z. destruct (persoon_eq_dec z o); [contradiction|].
    destruct (persoon_eq_dec z n) as [->|]; [reflexivity|discriminate]. }
  assert (Hg : forall z, treft o n z = false -> (if persoon_eq_dec z o then n else z) = z).
  { intros z Z. apply treft_false in Z as [Zo _].
    destruct (persoon_eq_dec z o); [contradiction|reflexivity]. }
  induction c as [|x t IH]; [reflexivity|].
  destruct (treft o n x) eqn:X.
  - rewrite opvolg_treft by exact X. destruct t as [|y t'].
    + simpl. rewrite (Hf x X). reflexivity.
    + rewrite (laatste_cons_ne x (y :: t')) by discriminate.
      destruct (na_treffer_suffix o n (y :: t')) as [pre E].
      destruct (na_treffer o n (y :: t')) as [|w r] eqn:N.
      * destruct (na_treffer_leeg o n (y :: t')) as [z [L Z]]; [discriminate|exact N|].
        rewrite L. simpl. rewrite (Hf z Z). reflexivity.
      * rewrite (laatste_cons_ne n (w :: r)) by discriminate.
        assert (L : laatste (y :: t') = laatste (w :: r)).
        { rewrite E at 1. apply laatste_app_ne. discriminate. }
        rewrite L. destruct (laatste (w :: r)) as [z|] eqn:Lz; [|reflexivity].
        simpl. rewrite (Hg z); [reflexivity|].
        apply (na_treffer_vrij o n (y :: t')). rewrite N. apply laatste_In. exact Lz.
  - rewrite opvolg_vrij by exact X. destruct t as [|y t'].
    + simpl. rewrite (Hg x X). reflexivity.
    + rewrite (laatste_cons_ne x (y :: t')) by discriminate.
      rewrite (laatste_cons_ne x (opvolg o n (y :: t'))) by (apply opvolg_ne; discriminate).
      exact IH.
Qed.

Lemma In_opvolg : forall o n c y,
  In y (opvolg o n c) -> y = n \/ (In y c /\ treft o n y = false).
Proof.
  intros o n. induction c as [|x t IH]; intros y H; [destruct H|].
  destruct (treft o n x) eqn:X.
  - rewrite opvolg_treft in H by exact X.
    destruct H as [<-|H]; [left; reflexivity|]. right. split.
    + right. destruct (na_treffer_suffix o n t) as [pre E]. rewrite E.
      apply in_or_app. right. exact H.
    + exact (na_treffer_vrij o n t y H).
  - rewrite opvolg_vrij in H by exact X.
    destruct H as [<-|H]; [right; split; [left; reflexivity|exact X]|].
    destruct (IH y H) as [Hy|[Hy Hf]]; [left; exact Hy|right; split; [right; exact Hy|exact Hf]].
Qed.

Lemma In_n_opvolg : forall o n c x, In x c -> treft o n x = true -> In n (opvolg o n c).
Proof.
  intros o n. induction c as [|y t IH]; intros x Hx X; [destruct Hx|].
  destruct (treft o n y) eqn:Y.
  - rewrite opvolg_treft by exact Y. left. reflexivity.
  - rewrite opvolg_vrij by exact Y. right.
    destruct Hx as [->|Hx]; [congruence|]. eapply IH; eassumption.
Qed.

Lemma NoDup_opvolg : forall o n c, NoDup c -> NoDup (opvolg o n c).
Proof.
  intros o n. induction c as [|x t IH]; intros Hd; [constructor|].
  inversion Hd as [|? ? Hx Ht]; subst. destruct (treft o n x) eqn:X.
  - rewrite opvolg_treft by exact X. constructor.
    + intros H. pose proof (na_treffer_vrij o n t n H) as Z. rewrite treft_n in Z. discriminate.
    + destruct (na_treffer_suffix o n t) as [pre E]. rewrite E in Ht.
      eapply NoDup_app_r. exact Ht.
  - rewrite opvolg_vrij by exact X. constructor.
    + intros H. destruct (In_opvolg o n t x H) as [->|[Hin _]].
      * rewrite treft_n in X. discriminate.
      * contradiction.
    + apply IH. exact Ht.
Qed.

Lemma opvolg_app_vrij : forall o n l1 r, (forall y, In y l1 -> treft o n y = false) ->
  opvolg o n (l1 ++ r) = l1 ++ opvolg o n r.
Proof.
  intros o n l1 r. induction l1 as [|x l1 IH]; intros H; [reflexivity|].
  simpl app. rewrite opvolg_vrij by (apply H; left; reflexivity).
  rewrite IH; [reflexivity|]. intros y Hy. apply H. right. exact Hy.
Qed.

Lemma na_treffer_tot : forall o n l2 b l3,
  (forall y, In y l3 -> treft o n y = false) -> treft o n b = true ->
  na_treffer o n (l2 ++ b :: l3) = l3.
Proof.
  intros o n l2 b l3 H3 Hb. induction l2 as [|y l2 IH].
  - simpl app. cbn [na_treffer].
    assert (E : existsb (treft o n) l3 = false) by (apply (proj2 (existsb_false_iff (treft o n) l3)); exact H3).
    rewrite E, Hb. reflexivity.
  - simpl app. cbn [na_treffer].
    assert (E : existsb (treft o n) (l2 ++ b :: l3) = true).
    { apply existsb_exists. exists b. split; [apply in_or_app; right; left; reflexivity|exact Hb]. }
    rewrite E. exact IH.
Qed.

Lemma keten_wijzig : forall s g c gt x,
  keten (wijzig s g c gt) x = if goed_eq_dec x g then c else keten s x.
Proof. reflexivity. Qed.

Lemma keten_wijzig_eq : forall s g c gt, keten (wijzig s g c gt) g = c.
Proof. intros. rewrite keten_wijzig. destruct (goed_eq_dec g g); congruence. Qed.

Lemma keten_wijzig_neq : forall s g c gt x, x <> g -> keten (wijzig s g c gt) x = keten s x.
Proof. intros. rewrite keten_wijzig. destruct (goed_eq_dec x g); congruence. Qed.

Lemma gt_wijzig_zelfde : forall s g c gt,
  laatste c = laatste (keten s g) -> goede_trouw (wijzig s g c gt) g = goede_trouw s g.
Proof.
  intros s g c gt H. simpl. destruct (goed_eq_dec g g) as [_|]; [|congruence].
  rewrite H, zelfde_refl. reflexivity.
Qed.

Lemma gt_wijzig_neq : forall s g c gt x, x <> g ->
  goede_trouw (wijzig s g c gt) x = goede_trouw s x.
Proof. intros. simpl. destruct (goed_eq_dec x g); congruence. Qed.

(** Case-splitting tactic for [stap]. *)
Ltac breek :=
  repeat match goal with
  | H : context [if ?c then _ else _] |- _ => destruct c eqn:?
  | |- context [if ?c then _ else _] => destruct c eqn:?
  | H : context [match ?l with [] => _ | _ :: _ => _ end] |- _ =>
      let E := fresh "E" in destruct l eqn:E
  | |- context [match ?l with [] => _ | _ :: _ => _ end] =>
      let E := fresh "E" in destruct l eqn:E
  end.

(** ** Well-formedness is preserved *)
Theorem stap_wf : forall s e, wf s -> wf (stap s e).
Proof.
  intros s e Hwf x.
  assert (Hw : forall g c gt, NoDup c -> NoDup (keten (wijzig s g c gt) x)).
  { intros g c gt Hc. rewrite keten_wijzig. destruct (goed_eq_dec x g); auto. }
  destruct e as [p g gt|p g|p g|h q g gt|q r g gt|q r g gt|q r g gt
                |q r g er gt|h q g|p qq g kb gt|q g|o n]; simpl.
  - destruct (_ && _); auto. apply Hw. constructor; [intros []|constructor].
  - auto.
  - auto.
  - destruct (persoon_eq_dec h q); auto.
    destruct (_ || _); auto. apply Hw.
    constructor; [intros [E|[]]; congruence|]. constructor; [intros []|constructor].
  - destruct (keten s g) as [|y [|z l]] eqn:E; auto.
    destruct (persoon_eq_dec y q); auto. destruct (persoon_eq_dec r q); auto.
    apply Hw. constructor; [intros []|constructor].
  - destruct (_ && _ && _) eqn:B; auto. apply Hw.
    apply andb_true_iff in B as [_ B]. apply negb_true_iff in B.
    apply NoDup_snoc; [apply Hwf|]. intros Hin. apply inb_true in Hin. congruence.
  - destruct (_ && _ && _ && _); auto. apply Hw.
    destruct (tot_en_met_prefix r (keten s g)) as [suf E].
    pose proof (Hwf g) as Hd. rewrite E in Hd. eapply NoDup_app_l. exact Hd.
  - destruct (_ && _ && _ && _ && _) eqn:B; auto. apply Hw.
    apply andb_true_iff in B as [_ B]. apply negb_true_iff in B.
    apply NoDup_snoc; [apply NoDup_removelast, Hwf|].
    intros Hin. apply In_removelast in Hin. apply inb_true in Hin. congruence.
  - destruct (keten s g) as [|y [|z l]] eqn:E; auto.
    destruct (persoon_eq_dec y h); auto. destruct (persoon_eq_dec z q); auto.
    apply Hw. pose proof (Hwf g) as Hd. rewrite E in Hd. inversion Hd. subst. assumption.
  - destruct (_ && _); auto. apply Hw.
    destruct (tot_en_met_prefix p (keten s g)) as [suf E].
    pose proof (Hwf g) as Hd. rewrite E in Hd. eapply NoDup_app_l. exact Hd.
  - destruct (keten s g) as [|y [|z l]] eqn:E; auto.
    destruct (persoon_eq_dec y q); auto. apply Hw. constructor.
  - apply NoDup_opvolg. apply Hwf.
Qed.

Theorem verloop_wf : forall es s, wf s -> wf (verloop s es).
Proof.
  induction es as [|e es IH]; intros s H; [exact H|].
  simpl. apply IH. apply stap_wf. exact H.
Qed.

(** ** Art. 3:107: classification of possession *)

Lemma onmiddellijk_bezit_enkel : forall s p g,
  keten s g = [p] -> onmiddellijk_bezit s p g.
Proof.
  intros s p g E. split; [unfold bezit; rewrite E; reflexivity|].
  intros [h [_ [l1 [l2 E2]]]]. rewrite E in E2.
  destruct l1 as [|a [|b l1]]; simpl in E2; discriminate.
Qed.

Lemma middellijk_bezit_keten : forall s l h p g,
  keten s g = l ++ [h; p] -> h <> p -> middellijk_bezit s p g.
Proof.
  intros s l h p g E Hne. split.
  - unfold bezit. rewrite E. change [h; p] with ([h] ++ [p]).
    rewrite app_assoc. apply laatste_app_single.
  - exists h. split; [exact Hne|]. exists l, []. exact E.
Qed.

(** Art. 3:107 lid 2/3: in a well-formed state every bezit is either
    onmiddellijk or middellijk, and never both. *)

Theorem bezit_onmiddellijk_of_middellijk : forall s p g,
  wf s -> bezit s p g -> onmiddellijk_bezit s p g \/ middellijk_bezit s p g.
Proof.
  intros s p g Hwf Hb. pose proof Hb as Hb'. unfold bezit in Hb'.
  destruct (laatste_Some _ _ Hb') as [l E].
  induction l as [|a l' _] using rev_ind.
  - left. apply onmiddellijk_bezit_enkel. exact E.
  - right. apply (middellijk_bezit_keten s l' a p g).
    + rewrite E, <- app_assoc. reflexivity.
    + intros ->. pose proof (Hwf g) as Hd. rewrite E, <- app_assoc in Hd.
      apply NoDup_remove_2 in Hd. apply Hd. apply in_or_app. right. left. reflexivity.
Qed.

Theorem onmiddellijk_niet_middellijk : forall s p g,
  ~ (onmiddellijk_bezit s p g /\ middellijk_bezit s p g).
Proof. intros s p g [[_ H1] [_ H2]]. contradiction. Qed.

Theorem bezit_niet_houder : forall s p g, bezit s p g -> ~ houder s p g.
Proof. intros s p g Hb [_ Hn]. contradiction. Qed.

(** One bezitter per good. *)
Theorem bezitter_uniek : forall s p q g, bezit s p g -> bezit s q g -> p = q.
Proof. unfold bezit. intros. congruence. Qed.

(** Whoever holds a good is either its bezitter or a houder. *)
Theorem houdt_bezit_of_houder : forall s p g,
  houdt s p g -> bezit s p g \/ houder s p g.
Proof.
  intros s p g H. unfold bezit, houder.
  destruct (laatste (keten s g)) as [x|] eqn:E.
  - destruct (persoon_eq_dec x p) as [->|Hne]; [left; reflexivity|].
    right. split; [exact H|congruence].
  - right. split; [exact H|discriminate].
Qed.

(** Every holding chain that is not empty has a bezitter. *)
Theorem houdt_impliceert_bezitter : forall s p g,
  houdt s p g -> exists q, bezit s q g.
Proof.
  intros s p g H. unfold bezit. destruct (laatste (keten s g)) as [q|] eqn:E.
  - exists q. reflexivity.
  - apply laatste_None in E. unfold houdt in H. rewrite E in H. destruct H.
Qed.

(** ** Art. 3:112: possession is acquired only by inbezitneming, by
    overdracht (art. 3:114, 3:115, and acquisition through a holder,
    art. 3:110) or by opvolging onder algemene titel.  Tegenspraak
    (art. 3:111) counts as inbezitneming by the former houder. *)
Definition bezitsverwerving (p : Persoon) (g : Goed) (e : Gebeurtenis) : Prop :=
  match e with
  | Inbezitneming p' g' _ => p' = p /\ g' = g
  | Tegenspraak p' _ g' _ _ => p' = p /\ g' = g
  | VerkrijgingVoor _ q g' _ => q = p /\ g' = g
  | FeitelijkeOverdracht _ r g' _ => r = p /\ g' = g
  | Constitutum _ r g' _ => r = p /\ g' = g
  | BreviManu _ r g' _ => r = p /\ g' = g
  | LongaManu _ r g' _ _ => r = p /\ g' = g
  | Opvolging _ n => n = p
  | _ => False
  end.

Ltac sluit :=
  repeat match goal with
  | H : inb _ _ = true |- _ => apply inb_true in H
  | H : is_laatste _ _ = true |- _ => apply is_laatste_true in H
  | H : _ && _ = true |- _ => apply andb_true_iff in H as [? ?]
  | H : negb _ = true |- _ => apply negb_true_iff in H
  | H : _ || _ = true |- _ => apply orb_true_iff in H
  end.

Theorem bezit_slechts_verkregen_door : forall s e p g,
  ~ bezit s p g -> bezit (stap s e) p g -> bezitsverwerving p g e.
Proof.
  intros s e p g Hn Hb. unfold bezit in *.
  destruct e as [p' g' gt|p' g'|p' g'|h q g' gt|q r g' gt|q r g' gt|q r g' gt
                |q r g' er gt|h q g'|p' qq g' kb gt|q g'|o n]; simpl in Hb |- *;
    try contradiction.
  - destruct (_ && _); [contradiction|].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. simpl in Hb. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (persoon_eq_dec h q); [contradiction|].
    destruct (_ || _); [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. simpl in Hb. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]]; try contradiction.
    destruct (persoon_eq_dec y q); [|contradiction].
    destruct (persoon_eq_dec r q); [contradiction|].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. simpl in Hb. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _); [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq, laatste_app_single in Hb. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. sluit.
      rewrite tot_en_met_laatste in Hb by assumption. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _ && _ && _); [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq, laatste_app_single in Hb. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]] eqn:E; try contradiction.
    destruct (persoon_eq_dec y h); [|contradiction].
    destruct (persoon_eq_dec z q); [|contradiction]. subst.
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. rewrite E, laatste_cons_cons in Hn. contradiction.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. sluit.
      rewrite tot_en_met_laatste in Hb by assumption. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]] eqn:E; try contradiction.
    destruct (persoon_eq_dec y q); [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. discriminate.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - rewrite laatste_opvolg in Hb.
    destruct (laatste (keten s g)) as [x|]; [|discriminate].
    simpl in Hb. destruct (persoon_eq_dec x o); congruence.
Qed.


(** Possession of a good is decidable in this model. *)
Lemma bezit_dec : forall s p g, {bezit s p g} + {~ bezit s p g}.
Proof.
  intros s p g. unfold bezit. destruct (laatste (keten s g)) as [x|].
  - destruct (persoon_eq_dec x p) as [->|Hne]; [left; reflexivity|right; congruence].
  - right. discriminate.
Qed.

(** Trace form of art. 3:112: whoever is not bezitter at the start and is
    bezitter at the end acquired possession by one of the listed events. *)
Theorem bezit_verloop_verkregen_door : forall es s p g,
  ~ bezit s p g -> bezit (verloop s es) p g -> Exists (bezitsverwerving p g) es.
Proof.
  induction es as [|e es IH]; intros s p g Hn Hb; [contradiction|].
  simpl in Hb. destruct (bezit_dec (stap s e) p g) as [H|H].
  - left. eapply bezit_slechts_verkregen_door; eassumption.
  - right. eapply IH; eassumption.
Qed.

(** ** Art. 3:111: a houder does not become bezitter in one step except
    through a titelwijziging event.  (The title itself is not modelled.)

    The houder does not become bezitter except through (i) a tegenspraak by
    himself of the other's right, (ii) an act of the person for whom he
    holds, here the traditio brevi manu of art. 3:115 onder b, or
    (iii) opvolging onder algemene titel (e.g. he inherits from the
    bezitter).  In particular his own change of mind or his own taking of
    power changes nothing. *)
Definition titelwijziging (p : Persoon) (g : Goed) (e : Gebeurtenis) : Prop :=
  match e with
  | Tegenspraak p' _ g' _ _ => p' = p /\ g' = g
  | BreviManu _ r g' _ => r = p /\ g' = g
  | Opvolging _ n => n = p
  | _ => False
  end.

Theorem houder_wordt_bezitter_alleen_door_titelwijziging_3_111 : forall s e p g,
  houder s p g -> bezit (stap s e) p g -> titelwijziging p g e.
Proof.
  intros s e p g [Hin Hn] Hb. unfold houdt, bezit in *.
  destruct e as [p' g' gt|p' g'|p' g'|h q g' gt|q r g' gt|q r g' gt|q r g' gt
                |q r g' er gt|h q g'|p' qq g' kb gt|q g'|o n]; simpl in Hb |- *;
    try contradiction.
  - destruct (_ && _) eqn:B; [contradiction|].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. simpl in Hb. injection Hb as ->.
      apply andb_false_iff in B as [B|B].
      * apply inb_true in Hin. congruence.
      * apply negb_false_iff, is_laatste_true in B. contradiction.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (persoon_eq_dec h q); [contradiction|].
    destruct (_ || _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. simpl in Hb. injection Hb as ->.
      apply orb_true_iff in B. destruct B as [B|B].
      * apply negb_true_iff in B. unfold inb in B.
        destruct (in_dec persoon_eq_dec p (keten s g')); [discriminate|contradiction].
      * apply is_enkel_true in B. exfalso. apply Hn. rewrite B. reflexivity.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]] eqn:E; try contradiction.
    destruct (persoon_eq_dec y q); [|contradiction].
    destruct (persoon_eq_dec r q); [contradiction|].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite E in Hin, Hn. destruct Hin as [<-|[]]. simpl in Hn. congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq, laatste_app_single in Hb. injection Hb as ->.
      sluit. apply inb_true in Hin. congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. sluit.
      rewrite tot_en_met_laatste in Hb by assumption. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _ && _ && _ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq, laatste_app_single in Hb. injection Hb as ->.
      sluit. apply inb_true in Hin. congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]] eqn:E; try contradiction.
    destruct (persoon_eq_dec y h); [|contradiction].
    destruct (persoon_eq_dec z q); [|contradiction]. subst.
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. rewrite E, laatste_cons_cons in Hn. contradiction.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (_ && _) eqn:B; [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. sluit.
      rewrite tot_en_met_laatste in Hb by assumption. split; congruence.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - destruct (keten s g') as [|y [|z l]] eqn:E; try contradiction.
    destruct (persoon_eq_dec y q); [|contradiction].
    destruct (goed_eq_dec g g') as [->|Hne].
    + rewrite keten_wijzig_eq in Hb. discriminate.
    + rewrite keten_wijzig_neq in Hb by exact Hne. contradiction.
  - rewrite laatste_opvolg in Hb.
    destruct (laatste (keten s g)) as [x|]; [|discriminate].
    simpl in Hb. destruct (persoon_eq_dec x o); congruence.
Qed.

(** A houder's own unilateral acts (a change of mind, taking power, an
    isolated exercise of power) leave the state, and hence his
    houderschap, unchanged.  This is how the model gives effect to
    art. 3:111: these events are defined to have no effect for a houder;
    whether a real act is one of them or a [Tegenspraak] is an input
    (art. 3:108). *)
Definition eigen_handeling (p : Persoon) (g : Goed) (e : Gebeurtenis) : Prop :=
  match e with
  | Wilsverandering p' g' => p' = p /\ g' = g
  | Inbezitneming p' g' _ => p' = p /\ g' = g
  | LosseMachtsuitoefening p' g' => p' = p /\ g' = g
  | _ => False
  end.

Theorem eigen_handeling_houder_geen_effect : forall s e p g,
  houder s p g -> eigen_handeling p g e -> stap s e = s.
Proof.
  intros s e p g [Hin Hn] He.
  destruct e; simpl in He |- *; try contradiction; try reflexivity.
  destruct He as [-> ->].
  assert (B : inb p (keten s g) && negb (is_laatste p (keten s g)) = true).
  { apply andb_true_iff. split; [apply inb_true; exact Hin|].
    apply negb_true_iff. destruct (is_laatste p (keten s g)) eqn:L; [|reflexivity].
    apply is_laatste_true in L. contradiction. }
  rewrite B. reflexivity.
Qed.

Theorem houder_eigen_handelingen_geen_effect : forall es s p g,
  houder s p g -> Forall (eigen_handeling p g) es -> verloop s es = s.
Proof.
  induction es as [|e es IH]; intros s p g Hh Hall; [reflexivity|].
  inversion Hall as [|? ? He Hrest]; subst. simpl.
  rewrite (eigen_handeling_houder_geen_effect s e p g Hh He).
  eapply IH; eassumption.
Qed.

(** ** Art. 3:110: acquisition through a holder under a legal relationship.
    h holds directly for q and q becomes middellijk bezitter, when q did
    not hold the good before, or held it himself and alone. *)
Theorem verkrijging_krachtens_rechtsverhouding_3_110 : forall s h q g gt,
  h <> q -> (~ In q (keten s g) \/ keten s g = [q]) ->
  let s' := stap s (VerkrijgingVoor h q g gt) in
  onmiddellijk_houder s' h g /\ middellijk_bezit s' q g /\ houdt_voor s' h q g.
Proof.
  intros s h q g gt Hne Hq s'. subst s'. simpl.
  destruct (persoon_eq_dec h q) as [|_]; [contradiction|].
  assert (B : negb (inb q (keten s g)) || is_enkel q (keten s g) = true).
  { apply orb_true_iff. destruct Hq as [Hq|Hq].
    - left. apply negb_true_iff. unfold inb.
      destruct (in_dec persoon_eq_dec q (keten s g)); [contradiction|reflexivity].
    - right. apply is_enkel_true. exact Hq. }
  rewrite B. set (s' := wijzig s g [h; q] gt).
  assert (E : keten s' g = [h; q]) by apply keten_wijzig_eq.
  split; [|split].
  - split; [split|].
    + unfold houdt. rewrite E. left. reflexivity.
    + rewrite E. simpl. congruence.
    + rewrite E. reflexivity.
  - apply (middellijk_bezit_keten s' [] h q g); assumption.
  - exists [], []. exact E.
Qed.

(** If q already possesses, [VerkrijgingVoor] never drops anyone who held
    the good. *)
Theorem verkrijging_voor_bezitter_behoudt_houders_3_110 : forall s h q g gt x,
  bezit s q g -> houdt s x g -> houdt (stap s (VerkrijgingVoor h q g gt)) x g.
Proof.
  intros s h q g gt x Hb Hx. simpl.
  destruct (persoon_eq_dec h q); [exact Hx|].
  destruct (negb (inb q (keten s g)) || is_enkel q (keten s g)) eqn:B; [|exact Hx].
  apply orb_true_iff in B as [B|B].
  - apply negb_true_iff in B. unfold inb in B.
    destruct (in_dec persoon_eq_dec q (keten s g)) as [|Hn]; [discriminate|].
    exfalso. apply Hn. apply laatste_In. exact Hb.
  - apply is_enkel_true in B. unfold houdt in *. rewrite keten_wijzig_eq.
    rewrite B in Hx. destruct Hx as [<-|[]]. right. left. reflexivity.
Qed.

(** If q did not hold the good, q acquires possession through h and the
    whole old chain ends (art. 3:117 lid 1: another acquires possession);
    only h, if he was in it, still holds. *)
Theorem verkrijging_voor_nieuwe_bezitter_3_110 : forall s h q g gt,
  h <> q -> ~ In q (keten s g) ->
  let s' := stap s (VerkrijgingVoor h q g gt) in
  keten s' g = [h; q] /\ (forall x, houdt s x g -> x <> h -> ~ houdt s' x g).
Proof.
  intros s h q g gt Hne Hq s'. subst s'. simpl.
  destruct (persoon_eq_dec h q) as [|_]; [contradiction|].
  assert (B : negb (inb q (keten s g)) || is_enkel q (keten s g) = true).
  { apply orb_true_iff. left. apply negb_true_iff. unfold inb.
    destruct (in_dec persoon_eq_dec q (keten s g)); [contradiction|reflexivity]. }
  rewrite B. split; [apply keten_wijzig_eq|].
  intros x Hx Hxh. unfold houdt. rewrite keten_wijzig_eq.
  intros [E|[E|[]]]; [congruence|]. subst x. contradiction.
Qed.

(** ** Art. 3:113 lid 1: someone who does not yet hold takes factual power:
    he becomes onmiddellijk bezitter, the good-faith bit is his input, and
    everyone who held the good before (the former bezitter and his
    houders) no longer holds it. *)
Theorem inbezitneming_3_113 : forall s p g gt,
  ~ In p (keten s g) ->
  let s' := stap s (Inbezitneming p g gt) in
  keten s' g = [p] /\ onmiddellijk_bezit s' p g /\ goede_trouw s' g = gt
  /\ (forall x, houdt s x g -> ~ houdt s' x g).
Proof.
  intros s p g gt Hn s'. subst s'. simpl.
  assert (B : inb p (keten s g) && negb (is_laatste p (keten s g)) = false).
  { apply andb_false_iff. left. unfold inb.
    destruct (in_dec persoon_eq_dec p (keten s g)); [contradiction|reflexivity]. }
  rewrite B. split; [apply keten_wijzig_eq|]. split; [|split].
  - apply onmiddellijk_bezit_enkel. apply keten_wijzig_eq.
  - simpl. destruct (goed_eq_dec g g) as [_|]; [|congruence].
    destruct (zelfde (laatste (keten s g)) (Some p)) eqn:Z; [|reflexivity].
    apply zelfde_true in Z. exfalso. apply Hn. apply laatste_In. exact Z.
  - intros x Hx. unfold houdt. rewrite keten_wijzig_eq. intros [<-|[]]. contradiction.
Qed.

(** Art. 3:107 lid 2 with 3:113: a bezitter who takes the good back from
    his houder(s) becomes onmiddellijk bezitter; nobody else holds any
    more; his good-faith bit does not change. *)
Theorem terugneming_door_bezitter : forall s p g gt,
  bezit s p g ->
  let s' := stap s (Inbezitneming p g gt) in
  keten s' g = [p] /\ onmiddellijk_bezit s' p g /\ goede_trouw s' g = goede_trouw s g
  /\ (forall x, x <> p -> ~ houdt s' x g).
Proof.
  intros s p g gt Hb s'. subst s'. simpl.
  assert (B : inb p (keten s g) && negb (is_laatste p (keten s g)) = false).
  { apply andb_false_iff. right. apply negb_false_iff. apply is_laatste_true. exact Hb. }
  rewrite B. split; [apply keten_wijzig_eq|]. split; [|split].
  - apply onmiddellijk_bezit_enkel. apply keten_wijzig_eq.
  - apply gt_wijzig_zelfde. rewrite Hb. reflexivity.
  - intros x Hx. unfold houdt. rewrite keten_wijzig_eq. intros [E|[]]. congruence.
Qed.

(** Art. 3:113 lid 2: when the good is in the possession of another,
    isolated exercises of power do not amount to inbezitneming: the
    bezitter keeps possession and the actor does not acquire it.  Whether a
    real act is such an isolated exercise is an input (art. 3:108). *)
Theorem losse_machtsuitoefening_3_113_lid2 : forall s p q g,
  bezit s q g -> q <> p ->
  let s' := stap s (LosseMachtsuitoefening p g) in
  bezit s' q g /\ ~ bezit s' p g.
Proof.
  intros s p q g Hb Hqp s'. subst s'. simpl. split; [exact Hb|].
  intros Hp. apply Hqp. eapply bezitter_uniek; eassumption.
Qed.

(** ** Art. 3:114: the onmiddellijk bezitter transfers his power. *)
Theorem feitelijke_overdracht_3_114 : forall s q r g gt,
  keten s g = [q] -> r <> q ->
  let s' := stap s (FeitelijkeOverdracht q r g gt) in
  onmiddellijk_bezit s' r g /\ ~ houdt s' q g /\ goede_trouw s' g = gt.
Proof.
  intros s q r g gt E Hne s'. subst s'. simpl. rewrite E.
  destruct (persoon_eq_dec q q) as [_|]; [|congruence].
  destruct (persoon_eq_dec r q); [contradiction|].
  split; [|split].
  - apply onmiddellijk_bezit_enkel. apply keten_wijzig_eq.
  - unfold houdt. rewrite keten_wijzig_eq. intros [H|[]]. congruence.
  - simpl. destruct (goed_eq_dec g g) as [_|]; [|congruence]. rewrite E. simpl.
    destruct (persoon_eq_dec q r); [congruence|reflexivity].
Qed.

(** ** Art. 3:115 onder a: constitutum possessorium.  The vervreemder q
    becomes houder for the verkrijger r, who becomes middellijk bezitter;
    the factual holder does not change. *)
Theorem constitutum_possessorium_3_115_a : forall s q r g gt,
  soort g = Zaak -> bezit s q g -> ~ In r (keten s g) ->
  let s' := stap s (Constitutum q r g gt) in
  middellijk_bezit s' r g /\ houder s' q g /\ houdt_voor s' q r g
  /\ hd_error (keten s' g) = hd_error (keten s g).
Proof.
  intros s q r g gt Hz Hq Hr s'. subst s'. simpl.
  assert (B : is_zaak g && is_laatste q (keten s g) && negb (inb r (keten s g)) = true).
  { unfold is_zaak. rewrite Hz. simpl. apply andb_true_iff. split.
    - apply is_laatste_true. exact Hq.
    - apply negb_true_iff. unfold inb.
      destruct (in_dec persoon_eq_dec r (keten s g)); [contradiction|reflexivity]. }
  rewrite B. rewrite keten_wijzig_eq.
  destruct (laatste_Some _ _ Hq) as [l E].
  assert (Hqr : q <> r) by (intros ->; apply Hr; apply laatste_In; exact Hq).
  assert (E' : keten s g ++ [r] = l ++ [q; r]) by (rewrite E, <- app_assoc; reflexivity).
  split; [|split; [|split]].
  - apply (middellijk_bezit_keten _ l q r g); [rewrite keten_wijzig_eq; exact E'|exact Hqr].
  - unfold houder, houdt. rewrite keten_wijzig_eq, laatste_app_single. split.
    + apply in_or_app. left. apply laatste_In. exact Hq.
    + congruence.
  - exists l, []. rewrite keten_wijzig_eq. exact E'.
  - rewrite E. destruct l; reflexivity.
Qed.

(** ** Art. 3:115 onder b: traditio brevi manu.  The houder r becomes
    bezitter and the vervreemder q no longer holds.  If r was the
    onmiddellijk houder, r becomes onmiddellijk bezitter. *)
Theorem brevi_manu_3_115_b : forall s q r g gt,
  wf s -> soort g = Zaak -> bezit s q g -> houder s r g ->
  let s' := stap s (BreviManu q r g gt) in
  bezit s' r g /\ ~ houdt s' q g
  /\ (hd_error (keten s g) = Some r -> onmiddellijk_bezit s' r g).
Proof.
  intros s q r g gt Hwf Hz Hq [Hin Hn] s'. subst s'. simpl.
  assert (B : is_zaak g && is_laatste q (keten s g) && inb r (keten s g)
              && negb (is_laatste r (keten s g)) = true).
  { unfold is_zaak. rewrite Hz. simpl.
    apply andb_true_iff; split; [apply andb_true_iff; split|].
    - apply is_laatste_true. exact Hq.
    - apply inb_true. exact Hin.
    - apply negb_true_iff. destruct (is_laatste r (keten s g)) eqn:R; [|reflexivity].
      apply is_laatste_true in R. contradiction. }
  rewrite B. split; [|split].
  - unfold bezit. rewrite keten_wijzig_eq. apply tot_en_met_laatste. exact Hin.
  - unfold houdt. rewrite keten_wijzig_eq. intros Hq'.
    destruct (tot_en_met_prefix r (keten s g)) as [suf E].
    assert (Hsuf : suf <> []).
    { intros ->. rewrite app_nil_r in E. apply Hn. rewrite E.
      apply tot_en_met_laatste. exact Hin. }
    assert (Hqs : In q suf).
    { apply laatste_In. rewrite <- (laatste_app_ne (tot_en_met r (keten s g))) by exact Hsuf.
      rewrite <- E. exact Hq. }
    pose proof (Hwf g) as Hd. rewrite E in Hd.
    exact (NoDup_app_disj _ _ _ Hd Hq' Hqs).
  - intros Hhd. apply onmiddellijk_bezit_enkel. rewrite keten_wijzig_eq.
    destruct (keten s g) as [|x l]; [discriminate|]. simpl in Hhd. injection Hhd as ->.
    simpl. destruct (persoon_eq_dec r r); congruence.
Qed.

(** ** Art. 3:115 onder c: transfer to a third-party holder (longa manu).
    Without acknowledgment by the third person or notification to him,
    possession does not pass (art. 3:115 onder c, tweede volzin).  The one
    input [erkend] covers both "erkend" and "medegedeeld"; this lemma
    holds by the definition of [stap]. *)
Theorem longa_manu_zonder_erkenning_3_115_c : forall s q r g gt,
  stap s (LongaManu q r g false gt) = s.
Proof. reflexivity. Qed.

(** With acknowledgment or notification, the third person h who held
    for q now holds for r, and r is middellijk bezitter; q no longer holds. *)
Theorem longa_manu_3_115_c : forall s l h q r g gt,
  wf s -> soort g = Zaak -> keten s g = l ++ [h; q] -> ~ In r (keten s g) ->
  let s' := stap s (LongaManu q r g true gt) in
  middellijk_bezit s' r g /\ houdt_voor s' h r g /\ ~ houdt s' q g.
Proof.
  intros s l h q r g gt Hwf Hz E Hr s'. subst s'. cbv beta iota delta [stap].
  assert (Eq : keten s g = (l ++ [h]) ++ [q]) by (rewrite E, <- app_assoc; reflexivity).
  assert (B : true && is_zaak g && is_laatste q (keten s g)
              && Nat.leb 2 (length (keten s g)) && negb (inb r (keten s g)) = true).
  { unfold is_zaak. rewrite Hz. simpl.
    apply andb_true_iff; split; [apply andb_true_iff; split|].
    - apply is_laatste_true. rewrite Eq. apply laatste_app_single.
    - rewrite E, length_app, Nat.add_comm. reflexivity.
    - apply negb_true_iff. unfold inb.
      destruct (in_dec persoon_eq_dec r (keten s g)); [contradiction|reflexivity]. }
  rewrite B.
  assert (Erm : removelast (keten s g) ++ [r] = l ++ [h; r]).
  { rewrite Eq, removelast_last, <- app_assoc. reflexivity. }
  assert (Hhr : h <> r) by (intros ->; apply Hr; rewrite E; apply in_or_app; right; left; reflexivity).
  split; [|split].
  - apply (middellijk_bezit_keten _ l h r g); [rewrite keten_wijzig_eq; exact Erm|exact Hhr].
  - exists l, []. rewrite keten_wijzig_eq. exact Erm.
  - unfold houdt. rewrite keten_wijzig_eq, Erm. intros Hq.
    pose proof (Hwf g) as Hd. rewrite Eq in Hd.
    assert (Hqr : q <> r) by (intros ->; apply Hr; rewrite Eq; apply in_or_app; right; left; reflexivity).
    assert (In q (l ++ [h])) as Hql.
    { apply in_app_or in Hq as [Hq|[<-|[<-|[]]]].
      - apply in_or_app. left. exact Hq.
      - apply in_or_app. right. left. reflexivity.
      - congruence. }
    exact (NoDup_app_disj _ _ _ Hd Hql (or_introl eq_refl)).
Qed.

(** The 3:115 forms are for zaken only: for a vermogensrecht they have no
    effect in this model. *)
Theorem geen_3_115_voor_rechten : forall s q r g gt er,
  soort g = Vermogensrecht ->
  stap s (Constitutum q r g gt) = s /\ stap s (BreviManu q r g gt) = s
  /\ stap s (LongaManu q r g er gt) = s.
Proof.
  intros s q r g gt er Hz. simpl. unfold is_zaak. rewrite Hz.
  destruct er; simpl; repeat split.
Qed.

(** ** Art. 3:116: opvolging onder algemene titel.  The successor n takes
    over o's bezit with all its qualities and defects: the good-faith bit
    is unchanged. *)
Theorem opvolging_bezit_3_116 : forall s o n g,
  bezit s o g ->
  let s' := stap s (Opvolging o n) in
  bezit s' n g /\ goede_trouw s' g = goede_trouw s g.
Proof.
  intros s o n g Hb s'. subst s'. split; [|reflexivity].
  unfold bezit in *. simpl. rewrite laatste_opvolg, Hb. simpl.
  destruct (persoon_eq_dec o o); congruence.
Qed.

(** ... and o's houderschap, provided n was not already in the chain. *)
Theorem opvolging_houderschap_3_116 : forall s o n g,
  houder s o g -> ~ In n (keten s g) -> houder (stap s (Opvolging o n)) n g.
Proof.
  intros s o n g [Hin Hn] Hnn. unfold houder, houdt. simpl. split.
  - apply (In_n_opvolg o n (keten s g) o Hin). apply treft_o.
  - rewrite laatste_opvolg.
    destruct (laatste (keten s g)) as [x|] eqn:E; [|discriminate]. simpl.
    destruct (persoon_eq_dec x o) as [->|Hxo]; [congruence|].
    intros H. injection H as ->. apply Hnn. apply laatste_In. exact E.
Qed.

(** If the heir n already occurs in the chain (he held for o, or o held
    for him, directly or through others), the stretch between n and o's
    old place is a loop and collapses: what was before the first of them
    stays, then n, then what was after the last of them.  In particular
    whoever had the factual power keeps it (if l1 = [] that is n). *)
Theorem opvolging_erfgenaam_in_keten_3_116 : forall s o n g l1 l2 l3,
  wf s -> o <> n ->
  (keten s g = l1 ++ n :: l2 ++ o :: l3 \/ keten s g = l1 ++ o :: l2 ++ n :: l3) ->
  keten (stap s (Opvolging o n)) g = l1 ++ n :: l3.
Proof.
  intros s o n g l1 l2 l3 Hwf Hon Hc. simpl. pose proof (Hwf g) as Hd.
  assert (Hv : forall l, (forall y, In y l -> y <> o /\ y <> n) ->
            forall y, In y l -> treft o n y = false)
    by (intros l H y Hy; apply treft_false; auto).
  destruct Hc as [E|E]; rewrite E in Hd |- *.
  - rewrite opvolg_app_vrij.
    + rewrite opvolg_treft by apply treft_n.
      rewrite na_treffer_tot; [reflexivity| |apply treft_o].
      apply Hv. intros y Hy. split; intros ->.
      * apply (NoDup_remove_2 (l1 ++ n :: l2) l3 o); [rewrite <- app_assoc; exact Hd|].
        apply in_or_app. right. exact Hy.
      * apply (NoDup_remove_2 l1 (l2 ++ o :: l3) n Hd).
        apply in_or_app. right. apply in_or_app. right. right. exact Hy.
    + apply Hv. intros y Hy. split; intros ->.
      * apply (NoDup_app_disj l1 _ o Hd Hy). right. apply in_or_app. right. left. reflexivity.
      * apply (NoDup_app_disj l1 _ n Hd Hy). left. reflexivity.
  - rewrite opvolg_app_vrij.
    + rewrite opvolg_treft by apply treft_o.
      rewrite na_treffer_tot; [reflexivity| |apply treft_n].
      apply Hv. intros y Hy. split; intros ->.
      * apply (NoDup_remove_2 l1 (l2 ++ n :: l3) o Hd).
        apply in_or_app. right. apply in_or_app. right. right. exact Hy.
      * apply (NoDup_remove_2 (l1 ++ o :: l2) l3 n); [rewrite <- app_assoc; exact Hd|].
        apply in_or_app. right. exact Hy.
    + apply Hv. intros y Hy. split; intros ->.
      * apply (NoDup_app_disj l1 _ o Hd Hy). left. reflexivity.
      * apply (NoDup_app_disj l1 _ n Hd Hy). right. apply in_or_app. right. left. reflexivity.
Qed.

(** The heir of the bezitter who was himself a houder of the good becomes
    its bezitter; his houderschap ends (bezit and houderschap merge). *)
Theorem opvolging_houder_erft_van_bezitter_3_116 : forall s o n g,
  houder s n g -> bezit s o g -> o <> n ->
  let s' := stap s (Opvolging o n) in bezit s' n g /\ ~ houder s' n g /\ ~ houdt s' o g.
Proof.
  intros s o n g [Hin _] Hb Hon s'. subst s'. split; [|split].
  - unfold bezit in *. simpl. rewrite laatste_opvolg, Hb. simpl.
    destruct (persoon_eq_dec o o); congruence.
  - intros [_ H]. apply H. simpl. rewrite laatste_opvolg, Hb. simpl.
    destruct (persoon_eq_dec o o); congruence.
  - unfold houdt. simpl. intros H. destruct (In_opvolg o n _ o H) as [E|[_ T]].
    + contradiction.
    + rewrite treft_o in T. discriminate.
Qed.

(** The heir of a houder who is himself the bezitter (e.g. the owner
    inherits from his tenant) ends up as sole bezitter: houderschap and
    bezit merge (the deceased disappears from the chain). *)
Theorem opvolging_vermenging : forall s o n g,
  houder s o g -> bezit s n g -> o <> n ->
  let s' := stap s (Opvolging o n) in bezit s' n g /\ ~ houdt s' o g.
Proof.
  intros s o n g [Hin _] Hb Hon s'. subst s'. split.
  - unfold bezit in *. simpl. rewrite laatste_opvolg, Hb. simpl.
    destruct (persoon_eq_dec n o); congruence.
  - unfold houdt. simpl. intros H. destruct (In_opvolg o n _ o H) as [E|[_ T]].
    + contradiction.
    + rewrite treft_o in T. discriminate.
Qed.

(** ** Art. 3:111: tegenspraak.  Effective only if it is kenbaar and
    directed at the right of someone for whom the houder holds; then the
    houder becomes bezitter, the person contradicted no longer holds, and
    the good-faith bit is the [titel] input. *)
Theorem tegenspraak_3_111 : forall s p q g titel,
  wf s -> houder s p g -> In q (na_persoon p (keten s g)) ->
  let s' := stap s (Tegenspraak p q g true titel) in
  bezit s' p g /\ ~ houdt s' q g /\ goede_trouw s' g = titel.
Proof.
  intros s p q g titel Hwf [Hin Hn] Hq s'. subst s'. simpl.
  assert (B : inb p (keten s g) && negb (is_laatste p (keten s g))
              && inb q (na_persoon p (keten s g)) = true).
  { apply andb_true_iff. split; [apply andb_true_iff; split|].
    - apply inb_true. exact Hin.
    - apply negb_true_iff. destruct (is_laatste p (keten s g)) eqn:L; [|reflexivity].
      apply is_laatste_true in L. contradiction.
    - apply inb_true. exact Hq. }
  rewrite B. split; [|split].
  - unfold bezit. rewrite keten_wijzig_eq. apply tot_en_met_laatste. exact Hin.
  - unfold houdt. rewrite keten_wijzig_eq. intros Hq'.
    pose proof (Hwf g) as Hd. rewrite (tot_en_met_na_persoon p (keten s g)) in Hd.
    exact (NoDup_app_disj _ _ _ Hd Hq' Hq).
  - simpl. destruct (goed_eq_dec g g) as [_|]; [|congruence].
    rewrite tot_en_met_laatste by exact Hin.
    destruct (zelfde (laatste (keten s g)) (Some p)) eqn:Z; [|reflexivity].
    apply zelfde_true in Z. contradiction.
Qed.

(** A tegenspraak that is not kenbaar changes nothing ("zolang niet
    blijkt"). *)
Theorem tegenspraak_niet_kenbaar_3_111 : forall s p q g titel,
  stap s (Tegenspraak p q g false titel) = s.
Proof. reflexivity. Qed.

(** A tegenspraak not directed at someone for whom p holds changes
    nothing. *)
Theorem tegenspraak_niet_gericht_3_111 : forall s p q g k titel,
  ~ In q (na_persoon p (keten s g)) -> stap s (Tegenspraak p q g k titel) = s.
Proof.
  intros s p q g k titel Hq. simpl.
  assert (B : inb q (na_persoon p (keten s g)) = false).
  { unfold inb. destruct (in_dec persoon_eq_dec q _); [contradiction|reflexivity]. }
  rewrite B, andb_false_r. reflexivity.
Qed.

(** A houder who becomes bezitter by tegenspraak without relying on a
    title ([titel = false]) is recorded as not te goeder trouw. *)
Theorem tegenspraak_zonder_titel_kwade_trouw : forall s p q g k,
  houder s p g -> bezit (stap s (Tegenspraak p q g k false)) p g ->
  goede_trouw (stap s (Tegenspraak p q g k false)) g = false.
Proof.
  intros s p q g k [Hin Hn] Hb. simpl in Hb |- *.
  destruct (k && inb p (keten s g) && negb (is_laatste p (keten s g))
            && inb q (na_persoon p (keten s g))).
  - simpl. destruct (goed_eq_dec g g) as [_|]; [|congruence].
    rewrite tot_en_met_laatste by exact Hin.
    destruct (zelfde (laatste (keten s g)) (Some p)) eqn:Z; [|reflexivity].
    apply zelfde_true in Z. contradiction.
  - unfold bezit in Hb. contradiction.
Qed.

(** ** Art. 3:107 lid 4: a houder is onmiddellijk or middellijk houder. *)
Theorem houder_onmiddellijk_of_middellijk : forall s p g,
  wf s -> houder s p g -> onmiddellijk_houder s p g \/ middellijk_houder s p g.
Proof.
  intros s p g Hwf Hh. pose proof (Hwf g) as Hd. pose proof Hh as Hh'.
  unfold houder, houdt in Hh'. destruct Hh' as [Hin Hn].
  destruct (keten s g) as [|x t] eqn:E; [destruct Hin|].
  destruct (persoon_eq_dec x p) as [->|Hxp].
  - left. split; [exact Hh|]. rewrite E. reflexivity.
  - right. split; [exact Hh|].
    destruct Hin as [->|Hin]; [congruence|].
    destruct (in_split p t Hin) as [l1 [l2 Et]].
    destruct l1 as [|a l1'] eqn:El.
    + exists x. split; [exact Hxp|]. exists [], l2. rewrite E, Et. reflexivity.
    + assert (Hne : a :: l1' <> []) by discriminate.
      destruct (exists_last Hne) as [l1'' [h Eh]].
      assert (Ec : keten s g = (x :: l1'') ++ h :: p :: l2).
      { rewrite E, Et, Eh, <- app_assoc. reflexivity. }
      exists h. split.
      * intros ->. assert (Hd' : NoDup (keten s g)) by (rewrite E; exact Hd).
        rewrite Ec in Hd'. apply (NoDup_remove_2 _ _ _ Hd'). apply in_or_app. right. left. reflexivity.
      * exists (x :: l1''), l2. exact Ec.
Qed.

(** ** Art. 3:117: loss of possession.  A bezitter loses possession only
    when he manifestly abandons the good, or when someone else acquires
    its possession (lid 1); otherwise possession continues (lid 2). *)
Theorem bezitsverlies_3_117 : forall s e q g,
  bezit s q g -> ~ bezit (stap s e) q g ->
  e = Prijsgeven q g \/ exists r, r <> q /\ bezit (stap s e) r g.
Proof.
  intros s e q g Hb Hn.
  assert (Hne : keten (stap s e) g <> [] \/ e = Prijsgeven q g).
  { unfold bezit in Hb.
    assert (Hc : keten s g <> []) by (intros E; rewrite E in Hb; discriminate).
    destruct e as [p' g' gt|p' g'|p' g'|h q' g' gt|q' r g' gt|q' r g' gt|q' r g' gt
                  |q' r g' er gt|h q' g'|p' qq g' kb gt|q' g'|o n]; simpl; try (left; exact Hc).
    - destruct (_ && _); [left; exact Hc|].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g'); [discriminate|exact Hc].
    - destruct (persoon_eq_dec h q'); [left; exact Hc|].
      destruct (_ || _); [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g'); [discriminate|exact Hc].
    - destruct (keten s g') as [|y [|z l]]; try (left; exact Hc).
      destruct (persoon_eq_dec y q'); [|left; exact Hc].
      destruct (persoon_eq_dec r q'); [left; exact Hc|].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g'); [discriminate|exact Hc].
    - destruct (_ && _ && _); [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g') as [->|]; [|exact Hc].
      destruct (keten s g'); discriminate.
    - destruct (_ && _ && _ && _) eqn:B; [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g') as [->|]; [|exact Hc].
      sluit. intros E. match goal with Hi : In r _ |- _ => pose proof (tot_en_met_laatste r _ Hi) as L end. rewrite E in L. discriminate.
    - destruct (_ && _ && _ && _ && _); [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g') as [->|]; [|exact Hc].
      destruct (removelast (keten s g')); discriminate.
    - destruct (keten s g') as [|y [|z l]]; try (left; exact Hc).
      destruct (persoon_eq_dec y h); [|left; exact Hc].
      destruct (persoon_eq_dec z q'); [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g'); [discriminate|exact Hc].
    - destruct (_ && _) eqn:B; [|left; exact Hc].
      left. rewrite keten_wijzig. destruct (goed_eq_dec g g') as [->|]; [|exact Hc].
      sluit. intros E. match goal with Hi : In p' _ |- _ => pose proof (tot_en_met_laatste p' _ Hi) as L end. rewrite E in L. discriminate.
    - destruct (keten s g') as [|y [|z l]] eqn:E; try (left; exact Hc).
      destruct (persoon_eq_dec y q'); [|left; exact Hc].
      destruct (goed_eq_dec g g') as [->|Hgg].
      + right. subst. rewrite E in Hb. simpl in Hb. injection Hb as ->. reflexivity.
      + left. rewrite keten_wijzig_neq by exact Hgg. exact Hc.
    - left. apply opvolg_ne. exact Hc. }
  destruct Hne as [Hne|He]; [|left; exact He].
  right. unfold bezit in *. destruct (laatste (keten (stap s e) g)) as [r|] eqn:L.
  - exists r. split; [congruence|reflexivity].
  - apply laatste_None in L. contradiction.
Qed.

(** ** Good-faith bit and art. 3:118 lid 2.

    Model property (a design choice, not the text of lid 2): as long as the
    same person is bezitter, the good-faith bit does not change at all.  So
    bad faith also persists; that follows from assessing good faith at the
    moment of acquisition (lid 1 is an input on the acquiring event), not
    from lid 2. *)
Theorem trouw_bit_onveranderd_zelfde_bezitter : forall s e q g,
  bezit s q g -> bezit (stap s e) q g ->
  goede_trouw (stap s e) g = goede_trouw s g.
Proof.
  intros s e q g Hb Hb'. unfold bezit in *.
  assert (Hw : forall g' c gt, laatste (keten (wijzig s g' c gt) g) = Some q ->
            goede_trouw (wijzig s g' c gt) g = goede_trouw s g).
  { intros g' c gt E. destruct (goed_eq_dec g g') as [->|Hne].
    - apply gt_wijzig_zelfde. rewrite keten_wijzig_eq in E. rewrite E, Hb. reflexivity.
    - apply gt_wijzig_neq. exact Hne. }
  destruct e as [p' g' gt|p' g'|p' g'|h q' g' gt|q' r g' gt|q' r g' gt|q' r g' gt
                |q' r g' er gt|h q' g'|p' qq g' kb gt|q' g'|o n]; simpl in Hb' |- *;
    try reflexivity; breek; try reflexivity; apply Hw; assumption.
Qed.

(** Art. 3:118 lid 2: "Is een bezitter eenmaal te goeder trouw, dan wordt
    hij geacht dit te blijven": while q stays bezitter, good faith
    continues. *)
Theorem goede_trouw_blijft_3_118_lid2 : forall s e q g,
  bezit s q g -> goede_trouw s g = true -> bezit (stap s e) q g ->
  goede_trouw (stap s e) g = true.
Proof.
  intros s e q g Hb Ht Hb'. rewrite (trouw_bit_onveranderd_zelfde_bezitter s e q g Hb Hb').
  exact Ht.
Qed.

(** Trace form: over any sequence of events during which q stays bezitter
    after every step. *)
Fixpoint blijft_bezitter (s : Toestand) (q : Persoon) (g : Goed) (es : list Gebeurtenis) : Prop :=
  match es with
  | [] => True
  | e :: es' => bezit (stap s e) q g /\ blijft_bezitter (stap s e) q g es'
  end.

Theorem trouw_bit_onveranderd_verloop : forall es s q g,
  bezit s q g -> blijft_bezitter s q g es ->
  goede_trouw (verloop s es) g = goede_trouw s g.
Proof.
  induction es as [|e es IH]; intros s q g Hb Hbl; [reflexivity|].
  destruct Hbl as [Hb' Hrest]. simpl.
  rewrite (IH (stap s e) q g Hb' Hrest).
  exact (trouw_bit_onveranderd_zelfde_bezitter s e q g Hb Hb').
Qed.

Theorem goede_trouw_blijft_verloop_3_118_lid2 : forall es s q g,
  bezit s q g -> goede_trouw s g = true -> blijft_bezitter s q g es ->
  goede_trouw (verloop s es) g = true.
Proof.
  intros es s q g Hb Ht Hbl. rewrite (trouw_bit_onveranderd_verloop es s q g Hb Hbl). exact Ht.
Qed.

End Bezit.

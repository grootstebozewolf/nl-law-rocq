(** * Cycle 8 (2026-12-13), RED: art. 1.2 lid 3 Wet IB 2001 says that a
      person has only one partner at a time, but its rule for choosing among
      several candidates leaves cases without an answer and cases with a
      contradictory one.

    Statute (official consolidated XML in sources/, BWBR0011353, version
    2026-01-01_1; the lid 3 text is the same in the first BWB version of
    every year 2011 to 2026), art. 1.2 lid 3:
      "Een persoon kan op enig moment slechts één partner hebben. Indien de
       belastingplichtige op grond van het eerste lid op dat moment meer dan
       één partner zou hebben, geldt als partner van de belastingplichtige
       degene die ingevolge artikel 5a van de Algemene wet inzake
       rijksbelastingen op dat moment als partner wordt aangemerkt; mocht op
       grond van artikel 5a van de Algemene wet inzake rijksbelastingen op
       dat moment geen persoon als partner zijn aangemerkt, geldt als partner
       degene die op grond van de in het eerste lid eerstgenoemde categorie
       als partner wordt aangemerkt."
    Lid 1 lists the categories: onderdeel a (a child was born from the
    relationship), b (a child recognised), c (pension scheme), d (a home
    together), e (adult with a minor child registered), f (partner the year
    before); all for "degene die op hetzelfde woonadres [...] staat
    ingeschreven".  "De eerstgenoemde categorie" is onderdeel a.

    The defect.  The tie-break has two steps: the partner of art. 5a AWR, and
    otherwise "degene die op grond van [onderdeel a]" is a partner.  It
    answers only if the first-named category holds for exactly one person.
    (i) Several candidates and nobody in onderdeel a (say one by c, one by d):
    the tie-break names no one.  (ii) Several candidates in onderdeel a
    itself (children from the relation with two co-resident people): it names
    two, against the first sentence.

    Faithful encoding.  A scenario is: the persons registered at the same
    address, for each person and each onderdeel (1 = a, ..., 6 = f) whether
    it holds, and the partner by art. 5a AWR (input, untouched; art. 5a lid 5
    AWR makes it at most one).  The candidates are the lid 1 persons plus the
    5a partner.  Lid 3 is encoded as the set it designates; what is a
    consistent outcome is then spelled out in two readings of how lid 1
    interacts with the designation (see [consistent_ruim],
    [consistent_streng]).  Open-textured and not modelled: whether the onderdelen
    hold (they are inputs), the "op dat moment" mechanics of lid 2 and lid 4,
    the symmetry between the partners of different persons. *)

From Stdlib Require Import List Bool Arith Lia.
Import ListNotations.

Definition Kandidaat := nat.

(** Onderdeel of lid 1: 1 = a, 2 = b, ..., 6 = f. *)
Definition OnderdeelNr := nat.

Record Scenario : Type := {
  kandidaten : list Kandidaat;                 (* registered at the same woonadres *)
  voldoet : Kandidaat -> OnderdeelNr -> bool;    (* onderdeel o of lid 1 holds for p *)
  awr_partner : option Kandidaat;              (* partner by art. 5a AWR: input *)
}.

Definition onderdelen : list OnderdeelNr := [1;2;3;4;5;6].

(** The persons that are a partner on the ground of lid 1. *)
Definition lid1_partners (s : Scenario) : list Kandidaat :=
  filter (fun p => existsb (voldoet s p) onderdelen) (kandidaten s).

(** The persons that, without lid 3, would be partner: those of lid 1 and the
    partner by art. 5a AWR. *)
Definition totaal (s : Scenario) : list Kandidaat :=
  match awr_partner s with
  | Some q => q :: remove Nat.eq_dec q (lid1_partners s)
  | None => lid1_partners s
  end.

(** Those who satisfy "de in het eerste lid eerstgenoemde categorie". *)
Definition eerstgenoemd (s : Scenario) : list Kandidaat :=
  filter (fun p => voldoet s p 1) (lid1_partners s).

(** The frame of lid 3, second sentence, with the tie-break as a parameter:
    with more than one candidate the 5a partner goes first, and if there is
    none, [kies] decides; with at most one candidate the sentence does not
    apply.  The text as written and the amended text
    ([PartnerRangordeWijziging.gekozen_nieuw]) differ only in [kies]. *)
Definition lid3_met (kies : Scenario -> list Kandidaat) (s : Scenario)
  : list Kandidaat :=
  match totaal s with
  | _ :: _ :: _ =>
      match awr_partner s with
      | Some q => [q]
      | None => kies s
      end
  | l => l
  end.

(** Lid 3 as written: the tie-break is "de eerstgenoemde categorie". *)
Definition gekozen (s : Scenario) : list Kandidaat := lid3_met eerstgenoemd s.

(** Shared by every instance of the frame. *)
Lemma lid3_met_5a : forall kies s q,
  awr_partner s = Some q -> 2 <= length (totaal s) -> lid3_met kies s = [q].
Proof.
  intros kies s q H Hl. unfold lid3_met.
  destruct (totaal s) as [|a [|b t]]; simpl in Hl; try lia.
  rewrite H. reflexivity.
Qed.

Lemma lid3_met_hoogstens_een_kandidaat : forall kies s,
  length (totaal s) <= 1 -> lid3_met kies s = totaal s.
Proof.
  intros kies s H. unfold lid3_met.
  destruct (totaal s) as [|a [|b t]]; simpl in H; try lia; reflexivity.
Qed.

(** Consistent outcomes: [S] is the list of partners the taxpayer has.  Both
    readings demand: at most one (first sentence); only candidates; whoever
    lid 3 designates is in [S].  They differ in what happens to lid 1's
    "wordt mede verstaan" when lid 3 designates nobody:
    - ruim: lid 1 applies only when there is at most one candidate, so with
      several candidates and no designation nothing forces anyone into [S];
    - streng: whoever lid 1 makes a partner stays one unless lid 3 designates
      somebody. *)
Definition basis (s : Scenario) (S : list Kandidaat) : Prop :=
  length S <= 1
  /\ (forall p, In p S -> In p (totaal s))
  /\ (forall p, In p (gekozen s) -> In p S).

Definition consistent_ruim (s : Scenario) (S : list Kandidaat) : Prop :=
  basis s S /\ (length (totaal s) <= 1 -> forall p, In p (totaal s) -> In p S).

Definition consistent_streng (s : Scenario) (S : list Kandidaat) : Prop :=
  basis s S /\ (gekozen s = [] -> forall p, In p (totaal s) -> In p S).

(** QEX 1.  The taxpayer is registered with two others at one address; one
    is reported to a pension scheme as partner (onderdeel c = 3), the other
    shares a home owned together (onderdeel d = 4).  Nobody is in onderdeel
    a, and there is no marriage or notarial agreement (art. 5a AWR). *)
Definition geval_geen_a : Scenario := {|
  kandidaten := [1; 2];
  voldoet := fun p o => (Nat.eqb p 1 && Nat.eqb o 3) || (Nat.eqb p 2 && Nat.eqb o 4);
  awr_partner := None |}.

(** QEX 2.  Two co-resident persons each had a child with the taxpayer
    (onderdeel a = 1 holds for both); no art. 5a AWR partner. *)
Definition geval_twee_a : Scenario := {|
  kandidaten := [1; 2];
  voldoet := fun p o => Nat.eqb o 1;
  awr_partner := None |}.

(** Both scenarios have two candidates under lid 1. *)
Theorem geval_geen_a_twee_kandidaten : totaal geval_geen_a = [1; 2].
Proof. reflexivity. Qed.

Theorem geval_twee_a_twee_kandidaten : totaal geval_twee_a = [1; 2].
Proof. reflexivity. Qed.

(** (i) Lid 3 designates nobody. *)
Theorem qex_geen_a_niemand_gekozen : gekozen geval_geen_a = [].
Proof. reflexivity. Qed.

(** (i), ruim reading: the statute allows three different outcomes: no
    partner, or either candidate. *)
Theorem qex_geen_a_ruim_drie_uitkomsten :
  consistent_ruim geval_geen_a [] /\ consistent_ruim geval_geen_a [1]
  /\ consistent_ruim geval_geen_a [2].
Proof.
  repeat split; cbn; intros; try lia; try contradiction;
    try (destruct H as [<-|H]; [cbn; auto | contradiction]).
Qed.

(** (i), streng reading: no outcome is consistent with the text. *)
Theorem qex_geen_a_streng_geen_uitkomst :
  forall S, ~ consistent_streng geval_geen_a S.
Proof.
  intros S [[Hlen [Hin Hk]] Hst].
  specialize (Hst eq_refl).
  pose proof (Hst 1 (or_introl eq_refl)) as H1.
  pose proof (Hst 2 (or_intror (or_introl eq_refl))) as H2.
  destruct S as [|a [|b t]]; simpl in *; try lia; try contradiction.
  all: try (destruct H1 as [->|H1]; destruct H2 as [<-|H2]; try discriminate; try contradiction).
Qed.

(** (ii) Lid 3 designates two persons. *)
Theorem qex_twee_a_twee_gekozen : gekozen geval_twee_a = [1; 2].
Proof. reflexivity. Qed.

(** (ii), in both readings: no outcome is consistent with the text.  The
    first sentence allows one partner, the second names two. *)
Theorem qex_twee_a_geen_uitkomst_ruim :
  forall S, ~ consistent_ruim geval_twee_a S.
Proof.
  intros S [[Hlen [Hin Hk]] _].
  pose proof (Hk 1 (or_introl eq_refl)) as H1.
  pose proof (Hk 2 (or_intror (or_introl eq_refl))) as H2.
  destruct S as [|a [|b t]]; simpl in *; try lia; try contradiction.
  all: try (destruct H1 as [->|H1]; destruct H2 as [<-|H2]; try discriminate; try contradiction).
Qed.

Theorem qex_twee_a_geen_uitkomst_streng :
  forall S, ~ consistent_streng geval_twee_a S.
Proof.
  intros S [[Hlen [Hin Hk]] _].
  pose proof (Hk 1 (or_introl eq_refl)) as H1.
  pose proof (Hk 2 (or_intror (or_introl eq_refl))) as H2.
  destruct S as [|a [|b t]]; simpl in *; try lia; try contradiction.
  all: try (destruct H1 as [->|H1]; destruct H2 as [<-|H2]; try discriminate; try contradiction).
Qed.

(** Where the text does answer: with a 5a partner (and every other case in
    which [gekozen] is a single person) the answer is unique and consistent. *)
Theorem gekozen_5a_gaat_voor : forall s q,
  awr_partner s = Some q -> 2 <= length (totaal s) -> gekozen s = [q].
Proof. intros s q H Hl. exact (lid3_met_5a eerstgenoemd s q H Hl). Qed.

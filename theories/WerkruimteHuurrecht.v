(** * Cycle 27 (2027-01-01), RED: art. 3.16 lid 13 Wet IB 2001 excepts a
      workspace only if the taxpayer meets the conditions of lid 1
      onderdelen a and b, which exclude each other.

    Statute (official consolidated XML, sources/BWBR0011353_2027-01-01_0.xml;
    history in sources/IB2001_art3.16_lid13_werkruimte_2005-2027.txt):

      art. 3.16 lid 1:
        "... tenzij de werkruimte een naar verkeersopvatting zelfstandig
         gedeelte van de woning vormt en:
         a. ingeval hij tevens een werkruimte buiten die woning ter
            beschikking heeft, hij [...] hoofdzakelijk in de werkruimte in
            die woning verwerft, of
         b. ingeval hij niet tevens een werkruimte buiten die woning ter
            beschikking heeft, hij [...] hoofdzakelijk in of vanuit de
            werkruimte in die woning verwerft en in belangrijke mate in de
            werkruimte in die woning verwerft."
      art. 3.16 lid 13:
        "... met uitzondering van kosten en lasten die verband houden met een
         werkruimte, [...] die een naar verkeersopvatting zelfstandig
         gedeelte van de woning vormt en ter zake waarvan de
         belastingplichtige voldoet aan de voorwaarden, bedoeld in het
         eerste lid, onderdelen a en b."

    Lid 13 is encoded literally, with "a en b" as a conjunction.  A
    distributive reading, under which the applicable one of the two
    onderdelen suffices, is not the subject of this file.
    Factual and open-textured notions are explicit boolean inputs.
    Amounts are in cents.  Only the exclusions of art. 3.16 lid 1 and lid 13
    are modelled; other exclusions and the size of the art. 3.19 addition are
    outside the model. *)

From Stdlib Require Import List Bool ZArith.
Import ListNotations.
Local Open Scope Z_scope.

Record hw_ruimte := HW_ruimte {
  (** The workspace is a separate part of the dwelling naar verkeersopvatting. *)
  hw_zelfstandig : bool;
  (** "ingeval hij tevens een werkruimte buiten die woning ter beschikking heeft" *)
  hw_ook_buiten : bool;
  hw_hoofdzakelijk_in : bool;
  hw_hoofdzakelijk_in_of_vanuit : bool;
  hw_belangrijk_in : bool
}.

Definition hw_lid1_a (w : hw_ruimte) : bool :=
  hw_ook_buiten w && hw_hoofdzakelijk_in w.

Definition hw_lid1_b (w : hw_ruimte) : bool :=
  negb (hw_ook_buiten w) && hw_hoofdzakelijk_in_of_vanuit w && hw_belangrijk_in w.

(** Art. 3.16 lid 1: the exception after "tenzij". *)
Definition hw_lid1_uitzondering (w : hw_ruimte) : bool :=
  hw_zelfstandig w && (hw_lid1_a w || hw_lid1_b w).

Inductive hw_soort :=
| HW_werkruimte (w : hw_ruimte)   (** Costs related to this workspace. *)
| HW_overig.                      (** Other costs related to the rental right. *)

Record hw_post := HW_post {
  hw_soort_van : hw_soort;
  hw_bedrag : Z
}.

(** Art. 3.16 lid 13: true when this lid excludes the cost from deduction.
    [ondernemingshuur] means the cost relates to a rental right or similar
    right concerning a dwelling, belongs to the business assets, and is for
    the taxpayer himself. *)
(** [verbind] combines the two onderdelen of lid 1.  The current lid 13
    uses conjunction. *)
Definition hw_lid13_met (verbind : bool -> bool -> bool)
    (ondernemingshuur : bool) (p : hw_post) : bool :=
  ondernemingshuur &&
  match hw_soort_van p with
  | HW_werkruimte w => negb (hw_zelfstandig w && verbind (hw_lid1_a w) (hw_lid1_b w))
  | HW_overig => true
  end.

Definition hw_lid13_uitgesloten := hw_lid13_met andb.

Fixpoint hw_aftrek (regel : hw_post -> bool) (ps : list hw_post) : Z :=
  match ps with
  | [] => 0
  | p :: rest => (if regel p then 0 else hw_bedrag p) + hw_aftrek regel rest
  end.

Definition hw_aftrek_lid13 (ondernemingshuur : bool) (ps : list hw_post) : Z :=
  hw_aftrek (hw_lid13_uitgesloten ondernemingshuur) ps.

(** Art. 3.16 lid 1 for the same workspace cost in a dwelling that does not
    belong to the business assets.  Only workspace costs are covered by lid 1. *)
Definition hw_lid1_uitgesloten (w : hw_ruimte) : bool :=
  negb (hw_lid1_uitzondering w).

(** Art. 3.19 lid 1 second sentence: the first sentence does not apply when
    the costs related to a business rental right are wholly or partly not
    deductible under art. 3.16 lid 13.  True means that the addition of the
    first sentence applies, assuming the dwelling is a main residence.
    A zero amount is not treated as a non-deductible cost. *)
Definition hw_bijtelling_met (regel : hw_post -> bool) (ps : list hw_post) : bool :=
  negb (existsb (fun p => regel p && negb (Z.eqb (hw_bedrag p) 0)) ps).

Definition hw_bijtelling (ondernemingshuur : bool) (ps : list hw_post) : bool :=
  hw_bijtelling_met (hw_lid13_uitgesloten ondernemingshuur) ps.

(** Two exclusion rules that agree on every item of a list give the same
    deduction and the same decision under art. 3.19 lid 1. *)
Lemma hw_aftrek_bijtelling_gelijk : forall r1 r2 ps,
  (forall p, In p ps -> r1 p = r2 p) ->
  hw_aftrek r1 ps = hw_aftrek r2 ps /\ hw_bijtelling_met r1 ps = hw_bijtelling_met r2 ps.
Proof.
  intros r1 r2 ps. induction ps as [|p rest IH]; intro H.
  - split; reflexivity.
  - assert (E : r1 p = r2 p) by (apply H; left; reflexivity).
    destruct (IH (fun q I => H q (or_intror I))) as [I1 I2].
    unfold hw_bijtelling_met in *.
    apply (f_equal negb) in I2. rewrite !Bool.negb_involutive in I2.
    cbn [hw_aftrek existsb]. rewrite E, I1, I2. split; reflexivity.
Qed.

(** QEX, 2027.  Sanne is a physiotherapist.  The right to rent her dwelling
    belongs to her business assets.  Her workspace has its own entrance and
    sanitary facilities and is a separate part of the dwelling.  She has no
    workspace outside the dwelling and earns her income chiefly in that
    workspace.  Yearly rent: EUR 3.000 for the workspace, EUR 9.000 for the
    rest of the dwelling.
    Tom, also a physiotherapist, has the same workspace and additionally a
    workspace outside the dwelling; he too earns his income chiefly in the
    workspace at home. *)
Definition hw_sanne_ruimte : hw_ruimte :=
  {| hw_zelfstandig := true;
     hw_ook_buiten := false;
     hw_hoofdzakelijk_in := true;
     hw_hoofdzakelijk_in_of_vanuit := true;
     hw_belangrijk_in := true |}.

Definition hw_tom_ruimte : hw_ruimte :=
  {| hw_zelfstandig := true;
     hw_ook_buiten := true;
     hw_hoofdzakelijk_in := true;
     hw_hoofdzakelijk_in_of_vanuit := true;
     hw_belangrijk_in := true |}.

Definition hw_sanne : list hw_post :=
  [HW_post (HW_werkruimte hw_sanne_ruimte) 300000; HW_post HW_overig 900000].
Definition hw_tom : list hw_post :=
  [HW_post (HW_werkruimte hw_tom_ruimte) 300000; HW_post HW_overig 900000].

Theorem hw_a_en_b_sluiten_elkaar_uit : forall w,
  hw_lid1_a w && hw_lid1_b w = false.
Proof.
  intro w. unfold hw_lid1_a, hw_lid1_b.
  destruct (hw_ook_buiten w), (hw_hoofdzakelijk_in w); reflexivity.
Qed.

(** Sanne falls under onderdeel b, Tom under onderdeel a.  Lid 1 would not
    exclude either workspace cost in a private dwelling, but under the
    literal lid 13 neither deducts anything. *)
Theorem hw_qex :
  hw_lid1_b hw_sanne_ruimte = true /\
  hw_lid1_a hw_tom_ruimte = true /\
  hw_lid1_uitgesloten hw_sanne_ruimte = false /\
  hw_lid1_uitgesloten hw_tom_ruimte = false /\
  hw_aftrek_lid13 true hw_sanne = 0 /\
  hw_aftrek_lid13 true hw_tom = 0 /\
  hw_aftrek_lid13 false hw_sanne = 1200000.
Proof. repeat split; reflexivity. Qed.

(** The exception of the literal lid 13 never applies, for any workspace. *)
Theorem hw_lid13_uitzondering_vacuous : forall w c,
  hw_lid13_uitgesloten true (HW_post (HW_werkruimte w) c) = true.
Proof.
  intros w c. unfold hw_lid13_uitgesloten, hw_lid13_met. cbn [hw_soort_van].
  rewrite hw_a_en_b_sluiten_elkaar_uit.
  destruct (hw_zelfstandig w); reflexivity.
Qed.

Theorem hw_lid13_niets_aftrekbaar : forall ps,
  hw_aftrek_lid13 true ps = 0.
Proof.
  intro ps. unfold hw_aftrek_lid13.
  induction ps as [|p rest IH]; cbn [hw_aftrek]; [reflexivity|].
  rewrite IH.
  destruct p as [[w|] c]; cbn [hw_soort_van hw_bedrag].
  - rewrite (hw_lid13_uitzondering_vacuous w c). reflexivity.
  - reflexivity.
Qed.

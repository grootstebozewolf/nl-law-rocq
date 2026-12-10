(** * Cycle 5 (2026-12-10), RED: art. 8.14a lid 1 onderdeel c with lid 3 Wet IB
      2001: for partners with exactly equal arbeidsinkomen, lid 3 can never
      apply, and neither partner gets the inkomensafhankelijke
      combinatiekorting.

    Statute (official consolidated XML in sources/, BWBR0011353, version
    2026-01-01_1, same text in 2026-02-21_0), art. 8.14a:
      lid 1: "De inkomensafhankelijke combinatiekorting geldt voor de
       belastingplichtige indien: a. hij een arbeidsinkomen heeft dat meer
       bedraagt dan € 6.239; b. in het kalenderjaar gedurende ten minste zes
       maanden een kind [...] tot hetzelfde huishouden als de
       belastingplichtige behoort; en c. hij in het kalenderjaar geen partner
       heeft, dan wel indien hij wel een partner heeft, hij in het
       kalenderjaar een lager arbeidsinkomen heeft dan zijn partner. [...]"
      lid 2: "De inkomensafhankelijke combinatiekorting bedraagt 11,45% van
       het arbeidsinkomen, voor zover dat bij de belastingplichtige meer
       beloopt dan € 6.239, doch niet meer dan € 3.032."
      lid 3: "Indien het arbeidsinkomen van de belastingplichtige in het
       kalenderjaar gelijk is aan dat van zijn partner, geldt de
       inkomensafhankelijke combinatiekorting alleen voor de oudste
       belastingplichtige."

    The defect.  Onderdeel c demands a STRICTLY lower arbeidsinkomen than the
    partner.  Lid 3 is about the case that the two arbeidsinkomens are EQUAL
    and says the credit then applies "alleen voor de oudste", which only
    makes sense if one of the two can have it.  But with equal incomes
    neither partner satisfies onderdeel c, so neither has the credit, and
    lid 3, a restriction on who has it, restricts nothing: it is vacuous.
    A couple with equal arbeidsinkomen gets nothing, one with a difference of
    a single cent gets the full amount for the lower earner.

    Faithful encoding.  Lid 3 says "geldt ... alleen voor": a restriction on
    top of lid 1, so it is encoded as an extra conjunct, not as a second way
    to qualify.  (A purposive reading, lid 3 as an exception to onderdeel c,
    is the amended rule of the Green file; it is not the text.)  "De oudste"
    is encoded on a day number of birth: the one with the smaller (or equal)
    number.  The open-textured parts of lid 1 (onderdeel b, the household and
    the child; lid 1 second and third sentence; lid 4 and 5) are one input
    [kind] ("onderdeel b and the surrounding provisions are met").
    Arbeidsinkomen is an input in cents (art. 3.1 definition not modelled).
    The partner is given by arbeidsinkomen and birth day; art. 8.14a lid 5
    (gelijkstelling) is outside the model.  Not modelled either: the
    "jaarlijkse" indexation (art. 10.1 lid 1) and the 2026 consolidation date
    (the figures are those of version 2026-01-01_1). *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026.
Open Scope Z_scope.

(** The partner, as far as art. 8.14a looks at one: arbeidsinkomen in cents
    and day of birth (a smaller number is older). *)
Inductive Partner : Type :=
  | GeenPartner : Partner
  | MetPartner (arbeidsinkomen_partner geboortedag_partner : Z) : Partner.

Record Belastingplichtige : Type := {
  arbeidsinkomen : Z;      (* cents *)
  geboortedag : Z;         (* day number; smaller = older *)
  partner : Partner;
}.

(** Lid 1 onderdeel a: arbeidsinkomen meer dan € 6.239. *)
Definition drempel_iack : Z := euro 6239.
Definition onderdeel_a (b : Belastingplichtige) : Prop :=
  drempel_iack < arbeidsinkomen b.

(** Lid 1 onderdeel c with the comparison of the two arbeidsinkomens as a
    parameter: no partner, or [vgl] (own arbeidsinkomen) (partner's).  The
    statute prints a LOWER arbeidsinkomen ([Z.lt]); the amended rule of
    [CombinatiekortingGelijkWijziging] is the instance [Z.le]. *)
Definition onderdeel_c_met (vgl : Z -> Z -> Prop) (b : Belastingplichtige) : Prop :=
  match partner b with
  | GeenPartner => True
  | MetPartner pa _ => vgl (arbeidsinkomen b) pa
  end.

(** Onderdeel c as printed: a LOWER arbeidsinkomen than the partner. *)
Definition onderdeel_c (b : Belastingplichtige) : Prop :=
  onderdeel_c_met Z.lt b.

(** Lid 3: if the arbeidsinkomens are equal, the credit applies only for the
    oldest (not younger than the partner). *)
Definition lid3 (b : Belastingplichtige) : Prop :=
  match partner b with
  | GeenPartner => True
  | MetPartner pa gp => arbeidsinkomen b = pa -> geboortedag b <= gp
  end.

(** Art. 8.14a lid 1 with lid 3 and onderdeel c's comparison as a parameter.
    [kind] = onderdeel b and the other provisions of the article, taken as
    given. *)
Definition geldt_met (vgl : Z -> Z -> Prop) (kind : Prop)
  (b : Belastingplichtige) : Prop :=
  onderdeel_a b /\ kind /\ onderdeel_c_met vgl b /\ lid3 b.

(** Art. 8.14a lid 1 with lid 3, as written. *)
Definition geldt_huidig (kind : Prop) (b : Belastingplichtige) : Prop :=
  geldt_met Z.lt kind b.

(** Lid 2: the amount, in scaled units (rate per [S]). *)
Definition iack_bedrag (w : Z) : Z :=
  Z.min (sc (euro 3032)) (11450 * Z.max 0 (w - drempel_iack)).

(** ** Lid 3 is vacuous.  Whatever the facts, adding lid 3 to lid 1 changes
    nothing: where lid 3 has something to say (equal arbeidsinkomens),
    onderdeel c already fails. *)
Theorem lid3_is_vacuous : forall kind b,
  geldt_huidig kind b <-> (onderdeel_a b /\ kind /\ onderdeel_c b).
Proof.
  intros kind b. unfold geldt_huidig, geldt_met, lid3, onderdeel_c, onderdeel_c_met.
  destruct (partner b) as [|pa gp]; intuition lia.
Qed.

(** More directly: with equal arbeidsinkomens nobody has the credit, the
    oldest included. *)
Theorem gelijk_inkomen_geen_korting : forall kind b pa gp,
  partner b = MetPartner pa gp -> arbeidsinkomen b = pa ->
  ~ geldt_huidig kind b.
Proof.
  intros kind b pa gp Hp He [_ [_ [Hc _]]].
  unfold onderdeel_c, onderdeel_c_met in Hc. rewrite Hp in Hc. lia.
Qed.

(** ** The couple.  Anna (born earlier, day 100) and Bram (day 300) both
    earn exactly € 40.000 for the whole year and have a child of 8 at home
    for the whole year.  Neither has the credit, although art. 8.14a lid 2
    would give € 3.032 and lid 3 wants the older partner to have it. *)
Definition anna : Belastingplichtige :=
  {| arbeidsinkomen := euro 40000; geboortedag := 100;
     partner := MetPartner (euro 40000) 300 |}.
Definition bram : Belastingplichtige :=
  {| arbeidsinkomen := euro 40000; geboortedag := 300;
     partner := MetPartner (euro 40000) 100 |}.

Theorem qex_anna_geen_korting : forall kind, ~ geldt_huidig kind anna.
Proof. intros kind. eapply gelijk_inkomen_geen_korting; reflexivity. Qed.

Theorem qex_bram_geen_korting : forall kind, ~ geldt_huidig kind bram.
Proof. intros kind. eapply gelijk_inkomen_geen_korting; reflexivity. Qed.

(** The amount that lid 2 would give at € 40.000: the maximum, € 3.032. *)
Theorem qex_bedrag_zou_maximum_zijn : iack_bedrag (euro 40000) = sc (euro 3032).
Proof. vm_compute. reflexivity. Qed.

(** One cent decides: if Bram earned one cent more, Anna (the lower earner)
    would have the full credit.  Equal incomes: 0; one cent apart: € 3.032. *)
Definition anna_een_cent_minder : Belastingplichtige :=
  {| arbeidsinkomen := euro 40000; geboortedag := 100;
     partner := MetPartner (euro 40000 + 1) 300 |}.

Theorem qex_een_cent_verschil : forall kind,
  kind -> geldt_huidig kind anna_een_cent_minder.
Proof.
  intros kind Hk. unfold geldt_huidig, geldt_met, onderdeel_a, onderdeel_c_met, lid3,
    anna_een_cent_minder, drempel_iack, euro; simpl.
  repeat split; try assumption; try lia.
Qed.

(** And the discontinuity as one statement: the same woman, the same child,
    the same income; her partner earns the same, or one cent more.  She has
    the credit exactly in the second case, which is worth € 3.032. *)
Theorem qex_klif : forall kind,
  kind ->
  ~ geldt_huidig kind anna /\ geldt_huidig kind anna_een_cent_minder
  /\ iack_bedrag (arbeidsinkomen anna) = sc (euro 3032).
Proof.
  intros kind Hk. split; [apply qex_anna_geen_korting|].
  split; [apply qex_een_cent_verschil; assumption|].
  apply qex_bedrag_zou_maximum_zijn.
Qed.
